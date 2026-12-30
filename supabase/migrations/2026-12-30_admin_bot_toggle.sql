-- Admin-Schalter für Qu·Ci (Bot aktiv / pausiert)

BEGIN;

-- 1. admin_get_settings um bot_enabled erweitern
CREATE OR REPLACE FUNCTION public.admin_get_settings(p_admin_password text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_has_group_code BOOLEAN := FALSE;
  v_bot_raw TEXT;
  v_bot_enabled BOOLEAN := TRUE;
  v_topics JSONB;
  v_user_count BIGINT;
  v_opt_in_count BIGINT;
  v_question_count BIGINT;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT EXISTS(SELECT 1 FROM public.app_settings WHERE key = 'group_access_code_hash')
  INTO v_has_group_code;

  SELECT lower(trim(value)) INTO v_bot_raw
  FROM public.app_settings
  WHERE key = 'bot_enabled';

  v_bot_enabled := COALESCE(v_bot_raw, 'true') NOT IN ('false', '0', 'off', 'no');

  SELECT COUNT(*) INTO v_user_count FROM public.users;
  SELECT COUNT(*) INTO v_opt_in_count FROM public.users WHERE email_opt_in = TRUE AND email IS NOT NULL;
  SELECT COUNT(*) INTO v_question_count FROM public.questions;

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_topics
  FROM (
    SELECT t.id, t.name, t.is_active, COUNT(q.id) AS question_count
    FROM public.topics t
    LEFT JOIN public.questions q ON q.topic_id = t.id
    GROUP BY t.id, t.name, t.is_active
    ORDER BY lower(t.name) ASC
  ) sub;

  RETURN jsonb_build_object(
    'group_access_code', '',
    'has_group_code', v_has_group_code,
    'bot_enabled', v_bot_enabled,
    'user_count', v_user_count,
    'opt_in_count', v_opt_in_count,
    'question_count', v_question_count,
    'topics', v_topics
  );
END;
$function$;

-- 2. admin_set_bot_enabled RPC
CREATE OR REPLACE FUNCTION public.admin_set_bot_enabled(
  p_admin_password text,
  p_enabled boolean
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_enabled BOOLEAN := COALESCE(p_enabled, TRUE);
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('bot_enabled', CASE WHEN v_enabled THEN 'true' ELSE 'false' END, NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  RETURN v_enabled;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_set_bot_enabled(text, boolean) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_set_bot_enabled(text, boolean) TO anon, authenticated;

COMMIT;
