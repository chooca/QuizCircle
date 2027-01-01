-- QuizCircle News: neuer Typ 'quizcircle' für Admin-Ankündigungen

ALTER TABLE public.app_news
  DROP CONSTRAINT IF EXISTS app_news_source_check;

ALTER TABLE public.app_news
  ADD CONSTRAINT app_news_source_check
  CHECK (source IN ('manual', 'quizcircle', 'feature', 'new_topic', 'topic_expanded'));

CREATE OR REPLACE FUNCTION public.get_app_news(
  p_limit integer DEFAULT 20
)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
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
    -- 1. Manuelle App-News, QuizCircle-Ankündigungen & automatische Feature-News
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

    -- 2. Neue Themen der letzten 14 Tage (mit optionalem Admin-Override)
    SELECT
      'new_topic:' || t.id::text AS id,
      'new_topic:' || t.id::text AS item_key,
      'new_topic' AS source,
      COALESCE(o.title, 'Neues Thema: ' || t.name) AS title,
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
      AND t.created_at >= NOW() - INTERVAL '14 days'
      AND NOT EXISTS (
        SELECT 1 FROM deleted_keys dk WHERE dk.auto_key = 'new_topic:' || t.id::text
      )

    UNION ALL

    -- 3. Themenaufstockungen der letzten 14 Tage (> 1 Std. nach Erstellung der Kategorie, mit optionalem Admin-Override)
    SELECT
      'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD') AS id,
      'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD') AS item_key,
      'topic_expanded' AS source,
      COALESCE(o.title, 'Aufstockung: ' || t.name) AS title,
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
      AND q.created_at >= NOW() - INTERVAL '14 days'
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
        SELECT * FROM combined ORDER BY created_at DESC LIMIT LEAST(GREATEST(COALESCE(p_limit, 20), 1), 50)
      ) c
    ),
    '[]'::jsonb
  );
$function$;

REVOKE ALL ON FUNCTION public.get_app_news(integer) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_app_news(integer) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.admin_create_app_news(
  p_admin_password text,
  p_title text,
  p_body text DEFAULT NULL,
  p_source text DEFAULT 'manual'
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE
  v_title text;
  v_body text;
  v_source text;
  v_row public.app_news%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_title := btrim(COALESCE(p_title, ''));
  v_body := NULLIF(btrim(COALESCE(p_body, '')), '');
  v_source := CASE
    WHEN p_source IN ('manual', 'quizcircle', 'feature') THEN p_source
    ELSE 'manual'
  END;

  IF char_length(v_title) < 2 OR char_length(v_title) > 160 THEN
    RAISE EXCEPTION 'Titel muss zwischen 2 und 160 Zeichen lang sein.';
  END IF;

  IF v_body IS NOT NULL AND char_length(v_body) > 600 THEN
    RAISE EXCEPTION 'Beschreibung darf maximal 600 Zeichen lang sein.';
  END IF;

  INSERT INTO public.app_news (source, title, body)
  VALUES (v_source, v_title, v_body)
  RETURNING * INTO v_row;

  RETURN jsonb_build_object(
    'id', v_row.id::text,
    'item_key', COALESCE(v_row.auto_key, v_row.id::text),
    'source', v_row.source,
    'title', v_row.title,
    'body', v_row.body,
    'created_at', v_row.created_at,
    'is_auto', FALSE
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_create_app_news(text, text, text, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_create_app_news(text, text, text, text) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.admin_update_app_news(
  p_admin_password text,
  p_item_key text,
  p_title text,
  p_body text DEFAULT NULL,
  p_source text DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE
  v_key text;
  v_title text;
  v_body text;
  v_source text;
  v_row public.app_news%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_key := btrim(COALESCE(p_item_key, ''));
  v_title := btrim(COALESCE(p_title, ''));
  v_body := NULLIF(btrim(COALESCE(p_body, '')), '');

  IF v_key = '' THEN
    RAISE EXCEPTION 'Ungültiger News-Eintrag.';
  END IF;

  IF char_length(v_title) < 2 OR char_length(v_title) > 160 THEN
    RAISE EXCEPTION 'Titel muss zwischen 2 und 160 Zeichen lang sein.';
  END IF;

  IF v_body IS NOT NULL AND char_length(v_body) > 600 THEN
    RAISE EXCEPTION 'Beschreibung darf maximal 600 Zeichen lang sein.';
  END IF;

  IF v_key ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' THEN
    UPDATE public.app_news
    SET
      title = v_title,
      body = v_body,
      source = CASE
        WHEN p_source IN ('manual', 'quizcircle', 'feature') THEN p_source
        ELSE source
      END
    WHERE id = v_key::uuid
    RETURNING * INTO v_row;

    IF NOT FOUND THEN
      RAISE EXCEPTION 'News-Eintrag wurde nicht gefunden.';
    END IF;

    RETURN jsonb_build_object(
      'id', v_row.id::text,
      'item_key', COALESCE(v_row.auto_key, v_row.id::text),
      'source', v_row.source,
      'title', v_row.title,
      'body', v_row.body,
      'created_at', v_row.created_at,
      'is_auto', (v_row.source = 'feature' AND v_row.auto_key IS NOT NULL)
    );
  END IF;

  UPDATE public.app_news
  SET
    title = v_title,
    body = v_body,
    source = CASE
      WHEN source IN ('manual', 'quizcircle', 'feature')
       AND p_source IN ('manual', 'quizcircle', 'feature') THEN p_source
      ELSE source
    END,
    is_deleted = FALSE
  WHERE auto_key = v_key
  RETURNING * INTO v_row;

  IF FOUND THEN
    RETURN jsonb_build_object(
      'id', CASE WHEN v_row.source IN ('new_topic', 'topic_expanded') THEN v_key ELSE v_row.id::text END,
      'item_key', v_key,
      'source', v_row.source,
      'title', v_row.title,
      'body', v_row.body,
      'created_at', v_row.created_at,
      'is_auto', (v_row.source IN ('new_topic', 'topic_expanded') OR (v_row.source = 'feature' AND v_row.auto_key IS NOT NULL))
    );
  END IF;

  v_source := CASE
    WHEN v_key LIKE 'new_topic:%' THEN 'new_topic'
    WHEN v_key LIKE 'topic_expanded:%' THEN 'topic_expanded'
    WHEN p_source IN ('manual', 'quizcircle', 'feature') THEN p_source
    ELSE 'feature'
  END;

  INSERT INTO public.app_news (source, auto_key, title, body, is_deleted)
  VALUES (v_source, v_key, v_title, v_body, FALSE)
  ON CONFLICT (auto_key) DO UPDATE SET
    title = EXCLUDED.title,
    body = EXCLUDED.body,
    is_deleted = FALSE
  RETURNING * INTO v_row;

  RETURN jsonb_build_object(
    'id', v_key,
    'item_key', v_key,
    'source', v_row.source,
    'title', v_row.title,
    'body', v_row.body,
    'created_at', v_row.created_at,
    'is_auto', TRUE
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_update_app_news(text, text, text, text, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_update_app_news(text, text, text, text, text) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
