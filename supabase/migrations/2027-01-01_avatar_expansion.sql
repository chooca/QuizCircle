-- =============================================================================
-- MIGRATION: +4 Avatare je Kategorie Tierbabies, Monster & Smileys (jetzt je 12)
-- =============================================================================

BEGIN;

ALTER TABLE public.users
  DROP CONSTRAINT IF EXISTS users_avatar_key_format;

ALTER TABLE public.users
  ADD CONSTRAINT users_avatar_key_format CHECK (
    avatar_key IS NULL OR (
      length(avatar_key) <= 48 AND
      avatar_key ~ '^(cat|puppy|bunny|fox|panda|frog|duck|koala|bear|penguin|owl|piglet|blob|cyclops|horn|alien|cloud|dino|slime|cactus|ghost|bat|octopus|mushroom|happy|wink|love|star_eyes|sleepy|blush|cool|party_face|laugh|surprised|silly|angel|dump_happy|dump_wink|dump_love|dump_laugh|dump_shy|dump_peace|dump_wow|dump_cool|dump_angry|dump_party|dump_think|dump_star):(teal|sky|lavender|peach|rose|sun|sage|coral|indigo|slate):(none|bow|crown|glasses|party|leaf|halo|star|headphones)$'
    )
  );

CREATE OR REPLACE FUNCTION public.update_player_avatar(
  p_user_id uuid,
  p_recovery_code text,
  p_avatar_key text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_clean_avatar text;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_clean_avatar := NULLIF(lower(trim(coalesce(p_avatar_key, ''))), '');

  IF v_clean_avatar IS NOT NULL AND NOT (
    length(v_clean_avatar) <= 48 AND
    v_clean_avatar ~ '^(cat|puppy|bunny|fox|panda|frog|duck|koala|bear|penguin|owl|piglet|blob|cyclops|horn|alien|cloud|dino|slime|cactus|ghost|bat|octopus|mushroom|happy|wink|love|star_eyes|sleepy|blush|cool|party_face|laugh|surprised|silly|angel|dump_happy|dump_wink|dump_love|dump_laugh|dump_shy|dump_peace|dump_wow|dump_cool|dump_angry|dump_party|dump_think|dump_star):(teal|sky|lavender|peach|rose|sun|sage|coral|indigo|slate):(none|bow|crown|glasses|party|leaf|halo|star|headphones)$'
  ) THEN
    RAISE EXCEPTION 'Ungültige Avatar-Auswahl.';
  END IF;

  UPDATE public.users
  SET avatar_key = v_clean_avatar,
      last_active_at = NOW()
  WHERE id = v_user.id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'avatar_key', v_user.avatar_key,
    'recovery_code', public._format_recovery_code(p_recovery_code),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.update_player_avatar(uuid, text, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_avatar(uuid, text, text) TO anon, authenticated;

COMMIT;

NOTIFY pgrst, 'reload schema';
