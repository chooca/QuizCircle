-- Online-Status ("Kürzlich aktiv") in der Gegner-Auswahl bei Duellen
-- Ein Spieler gilt als "online", wenn last_active_at in den letzten 5 Minuten lag.

DROP FUNCTION IF EXISTS public.list_players_public();

CREATE OR REPLACE FUNCTION public.list_players_public()
RETURNS TABLE (
  id UUID,
  name TEXT,
  created_at TIMESTAMPTZ,
  last_active_at TIMESTAMPTZ,
  is_online BOOLEAN
)
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT
    u.id,
    u.name,
    u.created_at,
    u.last_active_at,
    coalesce(u.last_active_at >= (NOW() - INTERVAL '5 minutes'), FALSE) AS is_online
  FROM public.users u
  ORDER BY
    coalesce(u.last_active_at >= (NOW() - INTERVAL '5 minutes'), FALSE) DESC,
    u.last_active_at DESC NULLS LAST,
    lower(u.name) ASC;
$$;
