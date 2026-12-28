-- Benennt die Kategorie 'Berlin Special' in 'Allet Berlin!' um (idempotent).

UPDATE public.topics
SET name = 'Allet Berlin!'
WHERE name = 'Berlin Special'
  AND NOT EXISTS (
    SELECT 1 FROM public.topics WHERE name = 'Allet Berlin!'
  );

NOTIFY pgrst, 'reload schema';
