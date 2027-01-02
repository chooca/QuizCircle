-- Rename topics:
--   "Erdkunde" -> "Geografie"
--   "Recht"    -> "Recht & Gesetze"
-- Also update cached topic_name values inside public.duels.open_topic_name and public.duels.rounds_json.

UPDATE public.topics
SET name = 'Geografie'
WHERE name = 'Erdkunde'
  AND NOT EXISTS (SELECT 1 FROM public.topics WHERE name = 'Geografie');

UPDATE public.topics
SET name = 'Recht & Gesetze'
WHERE name = 'Recht'
  AND NOT EXISTS (SELECT 1 FROM public.topics WHERE name = 'Recht & Gesetze');

UPDATE public.duels
SET open_topic_name = CASE open_topic_name
  WHEN 'Erdkunde' THEN 'Geografie'
  WHEN 'Recht' THEN 'Recht & Gesetze'
  ELSE open_topic_name
END
WHERE open_topic_name IN ('Erdkunde', 'Recht');

UPDATE public.duels d
SET rounds_json = (
  SELECT jsonb_agg(
    CASE r ->> 'topic_name'
      WHEN 'Erdkunde' THEN jsonb_set(r, '{topic_name}', '"Geografie"'::jsonb)
      WHEN 'Recht' THEN jsonb_set(r, '{topic_name}', '"Recht & Gesetze"'::jsonb)
      ELSE r
    END
    ORDER BY ord
  )
  FROM jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) WITH ORDINALITY AS t(r, ord)
)
WHERE d.rounds_json IS NOT NULL
  AND jsonb_typeof(d.rounds_json) = 'array'
  AND EXISTS (
    SELECT 1
    FROM jsonb_array_elements(d.rounds_json) AS r
    WHERE r ->> 'topic_name' IN ('Erdkunde', 'Recht')
  );
