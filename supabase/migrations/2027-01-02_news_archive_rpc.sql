-- Add RPC to fetch all older QuizCircle News items for the archive modal
-- (includes all non-deleted manual, quizcircle, feature, new_topic, and topic_expanded items without the 14-day cutoff).

CREATE OR REPLACE FUNCTION public.get_app_news_archive(p_limit integer DEFAULT 200)
 RETURNS jsonb
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
  WITH deleted_keys AS (
    SELECT auto_key
    FROM public.app_news
    WHERE is_deleted = TRUE AND auto_key IS NOT NULL
  ),
  overrides AS (
    SELECT auto_key, title, body
    FROM public.app_news
    WHERE is_deleted = FALSE
      AND auto_key IS NOT NULL
      AND source IN ('new_topic', 'topic_expanded')
  ),
  combined AS (
    SELECT
      n.id::text AS id,
      COALESCE(n.auto_key, n.id::text) AS item_key,
      n.source AS source,
      n.title AS title,
      n.body AS body,
      n.created_at AS created_at,
      (n.source = 'feature' AND n.auto_key IS NOT NULL) AS is_auto
    FROM public.app_news n
    WHERE n.is_deleted = FALSE
      AND n.source IN ('manual', 'quizcircle', 'feature')

    UNION ALL

    SELECT
      'new_topic:' || t.id::text AS id,
      'new_topic:' || t.id::text AS item_key,
      'new_topic' AS source,
      COALESCE(o.title, t.name) AS title,
      COALESCE(
        o.body,
        CASE
          WHEN (SELECT COUNT(*) FROM public.questions q WHERE q.topic_id = t.id) > 0 THEN
            (SELECT COUNT(*)::text FROM public.questions q WHERE q.topic_id = t.id) || ' Fragen verfügbar'
          ELSE NULL
        END
      ) AS body,
      t.created_at AS created_at,
      TRUE AS is_auto
    FROM public.topics t
    LEFT JOIN overrides o ON o.auto_key = 'new_topic:' || t.id::text
    WHERE t.is_active = TRUE
      AND NOT EXISTS (
        SELECT 1 FROM deleted_keys dk WHERE dk.auto_key = 'new_topic:' || t.id::text
      )

    UNION ALL

    SELECT
      'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD') AS id,
      'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD') AS item_key,
      'topic_expanded' AS source,
      COALESCE(o.title, t.name) AS title,
      COALESCE(
        o.body,
        '+' || COUNT(*)::text || ' ' || CASE WHEN COUNT(*) = 1 THEN 'neue Frage' ELSE 'neue Fragen' END
      ) AS body,
      MAX(q.created_at) AS created_at,
      TRUE AS is_auto
    FROM public.topics t
    JOIN public.questions q ON q.topic_id = t.id
    LEFT JOIN overrides o
      ON o.auto_key = 'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD')
    WHERE t.is_active = TRUE
      AND q.created_at > t.created_at + INTERVAL '1 hour'
      AND NOT EXISTS (
        SELECT 1 FROM deleted_keys dk
        WHERE dk.auto_key = 'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD')
      )
    GROUP BY t.id, t.name, (q.created_at AT TIME ZONE 'Europe/Berlin')::date, o.title, o.body
  )
  SELECT COALESCE(
    (
      SELECT jsonb_agg(
        jsonb_build_object(
          'id', c.id,
          'item_key', c.item_key,
          'source', c.source,
          'title', c.title,
          'body', c.body,
          'created_at', c.created_at,
          'is_auto', c.is_auto
        )
        ORDER BY c.created_at DESC
      )
      FROM (
        SELECT * FROM combined ORDER BY created_at DESC LIMIT LEAST(GREATEST(COALESCE(p_limit, 200), 1), 300)
      ) c
    ),
    '[]'::jsonb
  );
$function$;

REVOKE ALL ON FUNCTION public.get_app_news_archive(integer) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_app_news_archive(integer) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
