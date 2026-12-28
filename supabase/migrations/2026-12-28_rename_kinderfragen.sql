-- Benennt die Kategorie 'Kinderfragen' in 'Quiz for Kids' um (idempotent).

UPDATE public.topics
SET name = 'Quiz for Kids'
WHERE name = 'Kinderfragen'
  AND NOT EXISTS (
    SELECT 1 FROM public.topics WHERE name = 'Quiz for Kids'
  );

NOTIFY pgrst, 'reload schema';
