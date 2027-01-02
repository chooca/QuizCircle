-- Cross-device once-only confetti celebrations for period winners
-- (daily, weekly, monthly, yearly) stored directly on the award tables.

ALTER TABLE public.daily_joker_awards
  ADD COLUMN IF NOT EXISTS celebrated_at timestamptz;

ALTER TABLE public.weekly_joker_awards
  ADD COLUMN IF NOT EXISTS celebrated_at timestamptz;

ALTER TABLE public.monthly_joker_awards
  ADD COLUMN IF NOT EXISTS celebrated_at timestamptz;

ALTER TABLE public.yearly_joker_awards
  ADD COLUMN IF NOT EXISTS celebrated_at timestamptz;

-- Mark existing historical awards as already celebrated once during rollout
UPDATE public.daily_joker_awards SET celebrated_at = NOW() WHERE celebrated_at IS NULL;
UPDATE public.weekly_joker_awards SET celebrated_at = NOW() WHERE celebrated_at IS NULL;
UPDATE public.monthly_joker_awards SET celebrated_at = NOW() WHERE celebrated_at IS NULL;
UPDATE public.yearly_joker_awards SET celebrated_at = NOW() WHERE celebrated_at IS NULL;

-- Return unseen period awards for the signed-in player (highest tier first)
CREATE OR REPLACE FUNCTION public.get_unseen_period_awards(
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_result jsonb := '[]'::jsonb;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_all_jokers();

  WITH unseen AS (
    SELECT
      'yearly'::text AS kind,
      4 AS tier_rank,
      award_year::text AS period_key,
      points::bigint AS points,
      awarded_at
    FROM public.yearly_joker_awards
    WHERE user_id = v_user.id AND celebrated_at IS NULL

    UNION ALL

    SELECT
      'monthly'::text AS kind,
      3 AS tier_rank,
      award_month::text AS period_key,
      points::bigint AS points,
      awarded_at
    FROM public.monthly_joker_awards
    WHERE user_id = v_user.id AND celebrated_at IS NULL

    UNION ALL

    SELECT
      'weekly'::text AS kind,
      2 AS tier_rank,
      award_week::text AS period_key,
      points::bigint AS points,
      awarded_at
    FROM public.weekly_joker_awards
    WHERE user_id = v_user.id AND celebrated_at IS NULL

    UNION ALL

    SELECT
      'daily'::text AS kind,
      1 AS tier_rank,
      award_date::text AS period_key,
      points::bigint AS points,
      awarded_at
    FROM public.daily_joker_awards
    WHERE user_id = v_user.id AND celebrated_at IS NULL
  )
  SELECT COALESCE(
    jsonb_agg(
      jsonb_build_object(
        'kind', kind,
        'period_key', period_key,
        'points', points,
        'awarded_at', awarded_at
      )
      ORDER BY tier_rank DESC, period_key DESC
    ),
    '[]'::jsonb
  )
  INTO v_result
  FROM unseen;

  RETURN v_result;
END;
$function$;

REVOKE ALL ON FUNCTION public.get_unseen_period_awards(uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_unseen_period_awards(uuid, text) TO anon, authenticated;

-- Mark specific period awards as celebrated (cross-device safe)
CREATE OR REPLACE FUNCTION public.mark_period_awards_seen(
  p_user_id uuid,
  p_recovery_code text,
  p_awards jsonb
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_item jsonb;
  v_kind text;
  v_period date;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

  IF p_awards IS NULL OR jsonb_typeof(p_awards) <> 'array' THEN
    RETURN jsonb_build_object('ok', TRUE);
  END IF;

  FOR v_item IN SELECT * FROM jsonb_array_elements(p_awards) LOOP
    v_kind := lower(trim(COALESCE(v_item ->> 'kind', '')));
    BEGIN
      v_period := (v_item ->> 'period_key')::date;
    EXCEPTION WHEN OTHERS THEN
      CONTINUE;
    END;

    IF v_kind = 'daily' THEN
      UPDATE public.daily_joker_awards
      SET celebrated_at = COALESCE(celebrated_at, NOW())
      WHERE user_id = v_user.id AND award_date = v_period;
    ELSIF v_kind = 'weekly' THEN
      UPDATE public.weekly_joker_awards
      SET celebrated_at = COALESCE(celebrated_at, NOW())
      WHERE user_id = v_user.id AND award_week = v_period;
    ELSIF v_kind = 'monthly' THEN
      UPDATE public.monthly_joker_awards
      SET celebrated_at = COALESCE(celebrated_at, NOW())
      WHERE user_id = v_user.id AND award_month = v_period;
    ELSIF v_kind = 'yearly' THEN
      UPDATE public.yearly_joker_awards
      SET celebrated_at = COALESCE(celebrated_at, NOW())
      WHERE user_id = v_user.id AND award_year = v_period;
    END IF;
  END LOOP;

  RETURN jsonb_build_object('ok', TRUE);
END;
$function$;

REVOKE ALL ON FUNCTION public.mark_period_awards_seen(uuid, text, jsonb) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.mark_period_awards_seen(uuid, text, jsonb) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
