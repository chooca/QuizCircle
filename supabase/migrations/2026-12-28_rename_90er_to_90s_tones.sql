-- Benennt die Kategorie '90er Popquiz' in '90s Tones' um (idempotent).

UPDATE public.topics
SET name = '90s Tones'
WHERE name = '90er Popquiz'
  AND NOT EXISTS (
    SELECT 1 FROM public.topics WHERE name = '90s Tones'
  );

NOTIFY pgrst, 'reload schema';
