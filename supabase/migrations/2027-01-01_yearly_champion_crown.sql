-- =============================================================================
-- MIGRATION: Öffentliche Read-Only-RPC für den aktuellen Jahreschampion (Krone)
-- =============================================================================

CREATE OR REPLACE FUNCTION public.get_yearly_champions()
RETURNS TABLE(user_id uuid, player_name text, award_year integer)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_prev_year date := (date_trunc('year', NOW() AT TIME ZONE 'Europe/Berlin') - interval '1 year')::date;
BEGIN
  RETURN QUERY
  SELECT
    yja.user_id,
    u.name AS player_name,
    EXTRACT(YEAR FROM yja.award_year)::int AS award_year
  FROM public.yearly_joker_awards yja
  JOIN public.users u ON u.id = yja.user_id
  WHERE yja.award_year = v_prev_year
    AND NOT COALESCE(u.is_bot, FALSE);
END;
$function$;

REVOKE ALL ON FUNCTION public.get_yearly_champions() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_yearly_champions() TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
