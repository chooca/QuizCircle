-- =============================================================================
-- MIGRATION: Zuletzt aktiv (last_active_at) im Spielerprofil speichern
-- =============================================================================
-- Idempotent: Bestehende Spieler und Daten bleiben vollständig erhalten.
-- =============================================================================

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS last_active_at TIMESTAMPTZ NOT NULL DEFAULT NOW();

-- Bestehende Spieler anhand ihrer letzten bekannten Aktivität initialisieren
UPDATE public.users u
SET last_active_at = GREATEST(
  u.created_at,
  COALESCE((SELECT MAX(se.earned_at) FROM public.score_events se WHERE se.user_id = u.id), u.created_at),
  COALESCE((SELECT MAX(h.answered_at) FROM public.user_question_history h WHERE h.user_id = u.id), u.created_at),
  COALESCE((SELECT MAX(d.updated_at) FROM public.duels d WHERE d.challenger_id = u.id OR d.opponent_id = u.id), u.created_at)
);

-- RPC: Aktivitätszeitstempel eines Spielers aktualisieren
CREATE OR REPLACE FUNCTION public.touch_player_activity(p_user_id UUID)
RETURNS TIMESTAMPTZ
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_now TIMESTAMPTZ := NOW();
BEGIN
  UPDATE public.users
  SET last_active_at = v_now
  WHERE id = p_user_id;

  RETURN v_now;
END;
$$;

-- register_player aktualisieren: liefert last_active_at
CREATE OR REPLACE FUNCTION public.register_player(
  p_group_code TEXT,
  p_name TEXT,
  p_email TEXT DEFAULT NULL,
  p_email_opt_in BOOLEAN DEFAULT FALSE,
  p_invited_by UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_code TEXT;
  v_inviter_id UUID := NULL;
  v_user public.users%ROWTYPE;
BEGIN
  IF NOT public.verify_group_code(p_group_code) THEN
    RAISE EXCEPTION 'Der eingegebene Gruppen-Zugangscode ist nicht gültig.';
  END IF;

  v_clean_name := trim(coalesce(p_name, ''));
  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (SELECT 1 FROM public.users WHERE lower(name) = lower(v_clean_name)) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen oder stelle dein Profil mit dem Wiederherstellungscode wieder her.';
  END IF;

  IF p_invited_by IS NOT NULL THEN
    SELECT id INTO v_inviter_id FROM public.users WHERE id = p_invited_by;
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  v_code := public._generate_recovery_code();

  INSERT INTO public.users (name, email, email_opt_in, recovery_code, invited_by, last_active_at)
  VALUES (
    v_clean_name,
    v_clean_email,
    coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL,
    v_code,
    v_inviter_id,
    NOW()
  )
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'invited_by', v_user.invited_by,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

-- recover_player aktualisieren: setzt & liefert last_active_at
CREATE OR REPLACE FUNCTION public.recover_player(p_recovery_code TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_norm TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_norm := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));
  IF length(v_norm) <> 8 THEN
    RAISE EXCEPTION 'Bitte gib einen gültigen 8-stelligen Wiederherstellungscode ein (z. B. ABCD-EF23).';
  END IF;

  UPDATE public.users
  SET last_active_at = NOW()
  WHERE upper(replace(recovery_code, '-', '')) = v_norm
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Kein Spielerprofil mit diesem Wiederherstellungscode gefunden.';
  END IF;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

-- submit_answer aktualisieren: aktualisiert last_active_at bei jeder Antwort
CREATE OR REPLACE FUNCTION public.submit_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL,
  p_duel_id UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_q public.questions%ROWTYPE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_safe_mode TEXT := CASE WHEN p_mode = 'mixed' THEN 'mixed' ELSE 'single' END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 20000), 20000));
BEGIN
  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  v_is_correct := upper(coalesce(p_selected_option, '')) = v_q.correct_option AND v_elapsed < 20000;
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE WHEN v_safe_mode = 'mixed' THEN 1.5 ELSE 1.0 END;

  IF v_is_correct THEN
    IF v_elapsed < 5000 THEN
      v_speed_bonus := greatest(1, least(5, ceil((5000 - v_elapsed) / 1000.0)::int));
    END IF;
    v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned
  );
END;
$$;

-- admin_list_users aktualisieren: liefert last_active_at
CREATE OR REPLACE FUNCTION public.admin_list_users(p_admin_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT
      u.id,
      u.name,
      u.email,
      u.email_opt_in,
      u.recovery_code,
      u.invited_by,
      ui.name AS invited_by_name,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.users ref
        WHERE ref.invited_by = u.id
      ), 0) AS invited_count,
      u.created_at,
      u.last_active_at,
      COALESCE((
        SELECT SUM(se.points)::BIGINT
        FROM public.score_events se
        WHERE se.user_id = u.id
      ), 0) AS total_points,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.user_question_history h
        WHERE h.user_id = u.id
      ), 0) AS answered_count
    FROM public.users u
    LEFT JOIN public.users ui ON ui.id = u.invited_by
    ORDER BY lower(u.name) ASC
  ) sub;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION public.touch_player_activity(UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.register_player(TEXT, TEXT, TEXT, BOOLEAN, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.recover_player(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_users(TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
