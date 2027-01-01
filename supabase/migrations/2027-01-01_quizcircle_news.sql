-- QuizCircle News: App-News, automatische Features, neue Themen & Themenaufstockungen
-- Admin kann manuelle News hinzufügen und beliebige (auch automatische) News löschen.

CREATE TABLE IF NOT EXISTS public.app_news (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  source text NOT NULL DEFAULT 'manual'
    CHECK (source IN ('manual', 'feature', 'new_topic', 'topic_expanded')),
  auto_key text UNIQUE,
  title text NOT NULL,
  body text,
  is_deleted boolean NOT NULL DEFAULT FALSE,
  created_at timestamptz NOT NULL DEFAULT NOW()
);

ALTER TABLE public.app_news ENABLE ROW LEVEL SECURITY;

-- Keine direkten Schreib-/Lesezugriffe für Clients; ausschließlich über SECURITY DEFINER RPCs
REVOKE ALL ON TABLE public.app_news FROM anon, authenticated;

-- Automatische Feature-News der aktuellen App-Versionen (idempotent via auto_key)
INSERT INTO public.app_news (source, auto_key, title, body, created_at)
VALUES
  (
    'feature',
    'feature:wanderpokal_badges',
    'Wanderpokal-Badges überall in der App',
    'Die aktuellen Tages-, Wochen-, Monats- und Jahressieger tragen ihr Badge (Sonne, grüner Blitz, blaue Medaille oder goldene Krone) direkt neben dem Namen – immer nur die höchste Auszeichnung.',
    TIMESTAMPTZ '2027-01-01 16:00:00+01'
  ),
  (
    'feature',
    'feature:open_challenges_ui',
    'Offene Herausforderungen klappbar & mit +',
    'Der Abschnitt für offene Herausforderungen startet kompakt eingeklappt und lässt sich jetzt direkt über das dezente + Icon starten.',
    TIMESTAMPTZ '2027-01-01 15:15:00+01'
  ),
  (
    'feature',
    'feature:joker_system',
    'Neues Joker-System für alle Sieger',
    'Zeitjoker (Tag, max. 5), Tauschjoker (Woche, max. 3), Doppelnjoker (Monat, max. 2) und der wöchentliche Jahresjoker für den Champion (max. 1).',
    TIMESTAMPTZ '2027-01-01 14:30:00+01'
  ),
  (
    'feature',
    'feature:highlights_feed',
    'Highlights in der Runde & Privatsphäre',
    'Die Pinnwand zeigt jetzt nur positive Highlights ohne minutengenaue Zeitstempel. Im Profil unter „Highlights teilen“ steuerst du genau, was sichtbar ist.',
    TIMESTAMPTZ '2027-01-01 10:40:00+01'
  ),
  (
    'feature',
    'feature:duel_full_review',
    'Gesamt-Review aller Runden im Duell',
    'Am Ende eines Duells über mehrere Runden werden jetzt alle Fragen sämtlicher Runden übersichtlich im Review angezeigt.',
    TIMESTAMPTZ '2027-01-01 09:00:00+01'
  ),
  (
    'feature',
    'feature:points_history',
    'Punkte-History (7 Tage) im Spielerprofil',
    'Im Spielerprofil kannst du jetzt genau nachsehen, wann und wofür du in den letzten 7 Tagen Punkte gesammelt hast.',
    TIMESTAMPTZ '2027-01-01 08:15:00+01'
  ),
  (
    'feature',
    'feature:avatar_dumplings',
    'Neue Avatare: Dumplings & mehr Emojis',
    'Die neue Kategorie „Dumplings“ sowie je 4 zusätzliche Avatare bei Tierbabies, Monster und Smileys sind jetzt im Profil auswählbar.',
    TIMESTAMPTZ '2027-01-01 07:30:00+01'
  )
ON CONFLICT (auto_key) DO NOTHING;

-- Öffentliche Abfrage für die Startseite (manual + feature + dynamische new_topic / topic_expanded)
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
  combined AS (
    -- 1. Manuelle Admin-News & automatische Feature-News
    SELECT
      n.id::text AS id,
      COALESCE(n.auto_key, n.id::text) AS item_key,
      n.source AS source,
      n.title AS title,
      n.body AS body,
      n.created_at AS created_at,
      (n.source <> 'manual') AS is_auto
    FROM public.app_news n
    WHERE n.is_deleted = FALSE
      AND n.source IN ('manual', 'feature')

    UNION ALL

    -- 2. Neue Themen der letzten 14 Tage
    SELECT
      'new_topic:' || t.id::text AS id,
      'new_topic:' || t.id::text AS item_key,
      'new_topic' AS source,
      'Neues Thema: ' || t.name AS title,
      CASE
        WHEN (SELECT COUNT(*) FROM public.questions q WHERE q.topic_id = t.id) > 0 THEN
          (SELECT COUNT(*)::text FROM public.questions q WHERE q.topic_id = t.id) || ' Fragen verfügbar'
        ELSE NULL
      END AS body,
      t.created_at AS created_at,
      TRUE AS is_auto
    FROM public.topics t
    WHERE t.is_active = TRUE
      AND t.created_at >= NOW() - INTERVAL '14 days'
      AND NOT EXISTS (
        SELECT 1 FROM deleted_keys dk WHERE dk.auto_key = 'new_topic:' || t.id::text
      )

    UNION ALL

    -- 3. Themenaufstockungen der letzten 14 Tage (> 1 Std. nach Erstellung der Kategorie)
    SELECT
      'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD') AS id,
      'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD') AS item_key,
      'topic_expanded' AS source,
      'Aufstockung: ' || t.name AS title,
      '+' || COUNT(*)::text || ' ' || CASE WHEN COUNT(*) = 1 THEN 'neue Frage' ELSE 'neue Fragen' END AS body,
      MAX(q.created_at) AS created_at,
      TRUE AS is_auto
    FROM public.topics t
    JOIN public.questions q ON q.topic_id = t.id
    WHERE t.is_active = TRUE
      AND q.created_at >= NOW() - INTERVAL '14 days'
      AND q.created_at > t.created_at + INTERVAL '1 hour'
      AND NOT EXISTS (
        SELECT 1 FROM deleted_keys dk
        WHERE dk.auto_key = 'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD')
      )
    GROUP BY t.id, t.name, (q.created_at AT TIME ZONE 'Europe/Berlin')::date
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

-- Admin: alle aktiven News (inkl. automatischer Einträge) auflisten
CREATE OR REPLACE FUNCTION public.admin_list_app_news(
  p_admin_password text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  RETURN public.get_app_news(50);
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_list_app_news(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_list_app_news(text) TO anon, authenticated;

-- Admin: manuelle News (oder Feature-News) anlegen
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
  v_source := CASE WHEN p_source = 'feature' THEN 'feature' ELSE 'manual' END;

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
    'is_auto', (v_row.source <> 'manual')
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_create_app_news(text, text, text, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_create_app_news(text, text, text, text) TO anon, authenticated;

-- Admin: News löschen (funktioniert auch für automatische Feature-, Themen- und Aufstockungs-News)
CREATE OR REPLACE FUNCTION public.admin_delete_app_news(
  p_admin_password text,
  p_item_key text
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE
  v_key text;
  v_source text;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_key := btrim(COALESCE(p_item_key, ''));
  IF v_key = '' THEN
    RAISE EXCEPTION 'Ungültiger News-Eintrag.';
  END IF;

  IF v_key ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' THEN
    UPDATE public.app_news
    SET is_deleted = TRUE
    WHERE id = v_key::uuid;
    RETURN FOUND;
  END IF;

  -- Falls auto_key bereits in app_news existiert (z.B. feature:*)
  UPDATE public.app_news
  SET is_deleted = TRUE
  WHERE auto_key = v_key;

  IF FOUND THEN
    RETURN TRUE;
  END IF;

  -- Tombstone für dynamische Themen- / Aufstockungs-News anlegen
  v_source := CASE
    WHEN v_key LIKE 'new_topic:%' THEN 'new_topic'
    WHEN v_key LIKE 'topic_expanded:%' THEN 'topic_expanded'
    ELSE 'feature'
  END;

  INSERT INTO public.app_news (source, auto_key, title, is_deleted)
  VALUES (v_source, v_key, 'Entfernter Eintrag', TRUE)
  ON CONFLICT (auto_key) DO UPDATE SET is_deleted = TRUE;

  RETURN TRUE;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_delete_app_news(text, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_delete_app_news(text, text) TO anon, authenticated;

-- Neue Themen & Themenaufstockungen wurden in QuizCircle News (get_app_news) verschoben.
CREATE OR REPLACE FUNCTION public.get_activity_feed(
  p_user_id uuid,
  p_recovery_code text,
  p_limit integer DEFAULT 10
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_limit integer := GREATEST(1, LEAST(20, COALESCE(p_limit, 10)));
  v_raw text;
  v_all text[] := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'period_winner', 'duel_reaction', 'milestone', 'new_topic', 'topic_expanded'];
  v_enabled_kinds text[] := v_all;
  v_now_local timestamp := NOW() AT TIME ZONE 'Europe/Berlin';
  v_prev_week_start timestamptz := (date_trunc('week', v_now_local) - interval '1 week') AT TIME ZONE 'Europe/Berlin';
  v_prev_week_end timestamptz := date_trunc('week', v_now_local) AT TIME ZONE 'Europe/Berlin';
  v_prev_week_label text := 'KW ' || to_char(date_trunc('week', v_now_local) - interval '1 week', 'IW');
  v_prev_month_start timestamptz := (date_trunc('month', v_now_local) - interval '1 month') AT TIME ZONE 'Europe/Berlin';
  v_prev_month_end timestamptz := date_trunc('month', v_now_local) AT TIME ZONE 'Europe/Berlin';
  v_prev_month_label text := to_char(date_trunc('month', v_now_local) - interval '1 month', 'YYYY-MM');
  v_prev_year_start timestamptz := (date_trunc('year', v_now_local) - interval '1 year') AT TIME ZONE 'Europe/Berlin';
  v_prev_year_end timestamptz := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';
  v_prev_year_label text := to_char(date_trunc('year', v_now_local) - interval '1 year', 'YYYY');
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT value INTO v_raw
  FROM public.app_settings
  WHERE key = 'activity_feed_enabled_kinds';

  IF v_raw IS NOT NULL AND trim(v_raw) <> '' THEN
    BEGIN
      SELECT COALESCE(array_agg(DISTINCT elem), ARRAY[]::text[])
      INTO v_enabled_kinds
      FROM jsonb_array_elements_text(v_raw::jsonb) AS elem
      WHERE elem = ANY(v_all);
    EXCEPTION WHEN others THEN
      v_enabled_kinds := v_all;
    END;
  END IF;

  IF COALESCE(array_length(v_enabled_kinds, 1), 0) = 0 THEN
    RETURN '[]'::jsonb;
  END IF;

  RETURN COALESCE(
    (
      WITH prev_week_winner AS (
        SELECT u.id, u.name
        FROM public.score_events se
        JOIN public.users u ON u.id = se.user_id
        WHERE 'period_winner' = ANY(v_enabled_kinds)
          AND v_prev_week_end >= NOW() - INTERVAL '14 days'
          AND se.earned_at >= v_prev_week_start
          AND se.earned_at < v_prev_week_end
          AND NOT COALESCE(u.is_bot, FALSE)
        GROUP BY u.id, u.name
        HAVING COALESCE(SUM(se.points), 0) > 0
        ORDER BY
          COALESCE(SUM(se.points), 0) DESC,
          COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily') AND se.points > 0) DESC,
          lower(u.name) ASC
        LIMIT 1
      ),
      prev_month_winner AS (
        SELECT u.id, u.name
        FROM public.score_events se
        JOIN public.users u ON u.id = se.user_id
        WHERE 'period_winner' = ANY(v_enabled_kinds)
          AND v_prev_month_end >= NOW() - INTERVAL '14 days'
          AND se.earned_at >= v_prev_month_start
          AND se.earned_at < v_prev_month_end
          AND NOT COALESCE(u.is_bot, FALSE)
        GROUP BY u.id, u.name
        HAVING COALESCE(SUM(se.points), 0) > 0
        ORDER BY
          COALESCE(SUM(se.points), 0) DESC,
          COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily') AND se.points > 0) DESC,
          lower(u.name) ASC
        LIMIT 1
      ),
      prev_year_winner AS (
        SELECT u.id, u.name
        FROM public.score_events se
        JOIN public.users u ON u.id = se.user_id
        WHERE 'period_winner' = ANY(v_enabled_kinds)
          AND v_prev_year_end >= NOW() - INTERVAL '14 days'
          AND se.earned_at >= v_prev_year_start
          AND se.earned_at < v_prev_year_end
          AND NOT COALESCE(u.is_bot, FALSE)
        GROUP BY u.id, u.name
        HAVING COALESCE(SUM(se.points), 0) > 0
        ORDER BY
          COALESCE(SUM(se.points), 0) DESC,
          COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily') AND se.points > 0) DESC,
          lower(u.name) ASC
        LIMIT 1
      ),
      feed AS (
        -- 1. PvP-Duelle (neutral, ohne Bot, ohne Punktestand)
        SELECT
          'duel:' || d.id::text AS id,
          'duel_completed' AS kind,
          d.updated_at AS created_at,
          COALESCE(u1.name, 'Spieler ausgetreten') AS actor_name,
          COALESCE(u2.name, 'Spieler ausgetreten') AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          CASE
            WHEN ABS(d.challenger_score - d.opponent_score) <= 20 THEN 'close'
            ELSE 'neutral'
          END AS outcome,
          NULL::text AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.duels d
        LEFT JOIN public.users u1 ON u1.id = d.challenger_id
        LEFT JOIN public.users u2 ON u2.id = d.opponent_id
        WHERE 'duel_completed' = ANY(v_enabled_kinds)
          AND d.status = 'completed'
          AND d.updated_at >= NOW() - INTERVAL '14 days'
          AND NOT COALESCE(u1.is_bot, FALSE)
          AND NOT COALESCE(u2.is_bot, FALSE)
          AND (
            u1.id IS NULL
            OR (
              COALESCE(u1.show_in_activity_feed, FALSE) = TRUE
              AND 'duel_completed' = ANY(COALESCE(u1.activity_feed_kinds, ARRAY[]::text[]))
            )
          )
          AND (
            u2.id IS NULL
            OR (
              COALESCE(u2.show_in_activity_feed, FALSE) = TRUE
              AND 'duel_completed' = ANY(COALESCE(u2.activity_feed_kinds, ARRAY[]::text[]))
            )
          )

        UNION ALL

        -- 2. Tageschallenge-Highlights (nur 4/5, 5/5 oder neue Serie)
        SELECT
          'daily:' || dca.challenge_date::text || ':' || dca.user_id::text AS id,
          'daily_completed' AS kind,
          dca.completed_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          dca.correct_count::int AS score_a,
          5 AS score_b,
          CASE WHEN COALESCE(dca.bonus_awarded, 0) > 0 THEN 'streak' ELSE 'highlight' END AS outcome,
          NULL::text AS detail,
          dca.points_earned::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.daily_challenge_attempts dca
        JOIN public.users u ON u.id = dca.user_id
        WHERE 'daily_completed' = ANY(v_enabled_kinds)
          AND COALESCE(u.is_bot, FALSE) = FALSE
          AND COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'daily_completed' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))
          AND (dca.correct_count >= 4 OR COALESCE(dca.bonus_awarded, 0) > 0)
          AND dca.completed_at >= NOW() - INTERVAL '14 days'

        UNION ALL

        -- 3. Tagessieger & Zeitjoker
        SELECT
          'joker:' || dja.award_date::text || ':' || dja.user_id::text AS id,
          'joker_won' AS kind,
          dja.awarded_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          'win' AS outcome,
          to_char(dja.award_date, 'DD.MM.') AS detail,
          1 AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.daily_joker_awards dja
        JOIN public.users u ON u.id = dja.user_id
        WHERE 'joker_won' = ANY(v_enabled_kinds)
          AND COALESCE(u.is_bot, FALSE) = FALSE
          AND COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'joker_won' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))
          AND dja.awarded_at >= NOW() - INTERVAL '14 days'

        UNION ALL

        -- 3b. Wochensieger (abgeschlossene Vorwoche)
        SELECT
          'winner:week:' || v_prev_week_label || ':' || w.id::text AS id,
          'period_winner' AS kind,
          v_prev_week_end AS created_at,
          w.name AS actor_name,
          NULL::text AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          'weekly' AS outcome,
          v_prev_week_label AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM prev_week_winner w
        JOIN public.users u ON u.id = w.id
        WHERE COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'period_winner' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))

        UNION ALL

        -- 3c. Monatssieger (abgeschlossener Vormonat)
        SELECT
          'winner:month:' || v_prev_month_label || ':' || w.id::text AS id,
          'period_winner' AS kind,
          v_prev_month_end AS created_at,
          w.name AS actor_name,
          NULL::text AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          'monthly' AS outcome,
          v_prev_month_label AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM prev_month_winner w
        JOIN public.users u ON u.id = w.id
        WHERE COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'period_winner' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))

        UNION ALL

        -- 3d. Jahressieger (abgeschlossenes Vorjahr)
        SELECT
          'winner:year:' || v_prev_year_label || ':' || w.id::text AS id,
          'period_winner' AS kind,
          v_prev_year_end AS created_at,
          w.name AS actor_name,
          NULL::text AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          'yearly' AS outcome,
          v_prev_year_label AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM prev_year_winner w
        JOIN public.users u ON u.id = w.id
        WHERE COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'period_winner' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))

        UNION ALL

        -- 4. Reaktionen zwischen echten Spielern
        SELECT
          'react:' || dr.id::text AS id,
          'duel_reaction' AS kind,
          dr.created_at AS created_at,
          COALESCE(us.name, 'Spieler ausgetreten') AS actor_name,
          CASE
            WHEN d.challenger_id = dr.sender_id THEN COALESCE(u2.name, 'Spieler ausgetreten')
            ELSE COALESCE(u1.name, 'Spieler ausgetreten')
          END AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          NULL::text AS outcome,
          dr.reaction_key AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.duel_reactions dr
        JOIN public.duels d ON d.id = dr.duel_id
        LEFT JOIN public.users us ON us.id = dr.sender_id
        LEFT JOIN public.users u1 ON u1.id = d.challenger_id
        LEFT JOIN public.users u2 ON u2.id = d.opponent_id
        WHERE 'duel_reaction' = ANY(v_enabled_kinds)
          AND dr.created_at >= NOW() - INTERVAL '14 days'
          AND NOT COALESCE(us.is_bot, FALSE)
          AND NOT COALESCE(u1.is_bot, FALSE)
          AND NOT COALESCE(u2.is_bot, FALSE)
          AND (
            us.id IS NULL
            OR (
              COALESCE(us.show_in_activity_feed, FALSE) = TRUE
              AND 'duel_reaction' = ANY(COALESCE(us.activity_feed_kinds, ARRAY[]::text[]))
            )
          )

        UNION ALL

        -- 5. Meilensteine & Serien
        SELECT
          'milestone:streak:' || se.id::text AS id,
          'milestone' AS kind,
          se.earned_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          'streak' AS outcome,
          NULL::text AS detail,
          CASE
            WHEN COALESCE(u.mixed_streak_best, 0) >= 10 THEN 10
            ELSE 5
          END AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.score_events se
        JOIN public.users u ON u.id = se.user_id
        WHERE 'milestone' = ANY(v_enabled_kinds)
          AND se.mode = 'streak_bonus'
          AND se.earned_at >= NOW() - INTERVAL '14 days'
          AND COALESCE(u.is_bot, FALSE) = FALSE
          AND COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'milestone' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))

      )
      SELECT jsonb_agg(
        jsonb_build_object(
          'id', f.id,
          'kind', f.kind,
          'created_at', f.created_at,
          'actor_name', f.actor_name,
          'target_name', f.target_name,
          'winner_name', f.winner_name,
          'loser_name', f.loser_name,
          'score_a', f.score_a,
          'score_b', f.score_b,
          'outcome', f.outcome,
          'detail', f.detail,
          'value_int', f.value_int
        )
        ORDER BY f.created_at DESC
      )
      FROM (
        SELECT * FROM feed ORDER BY created_at DESC LIMIT v_limit
      ) f
    ),
    '[]'::jsonb
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_activity_feed(uuid, text, integer) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_activity_feed(uuid, text, integer) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
