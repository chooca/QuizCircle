-- Kategorie 'Naturwissenschaften' in Spezialthema 'NaWi für Profis' umbenennen

BEGIN;

UPDATE public.topics
SET name = 'NaWi für Profis',
    is_special = TRUE
WHERE name = 'Naturwissenschaften';

COMMIT;
