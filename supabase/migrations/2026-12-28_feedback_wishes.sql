-- Spieler-Wünsche & Verbesserungsvorschläge (inkl. Admin-Verwaltung mit Prioritäten, Abhaken & Löschen)

CREATE TABLE IF NOT EXISTS public.feedback_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  player_name TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'wish' CHECK (category IN ('wish', 'improvement', 'bug', 'question')),
  message TEXT NOT NULL CHECK (char_length(trim(message)) >= 3 AND char_length(message) <= 1000),
  status TEXT NOT NULL DEFAULT 'open' CHECK (status IN ('open', 'done')),
  priority TEXT NOT NULL DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high')),
  admin_note TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_feedback_items_status_prio
  ON public.feedback_items (status, priority, created_at DESC);

ALTER TABLE public.feedback_items ENABLE ROW LEVEL SECURITY;

-- Direkter Zugriff bleibt gesperrt; alle Lese-/Schreibzugriffe laufen über SECURITY DEFINER RPCs.
DROP POLICY IF EXISTS "feedback_no_direct_access" ON public.feedback_items;
CREATE POLICY "feedback_no_direct_access"
  ON public.feedback_items
  FOR ALL
  USING (FALSE)
  WITH CHECK (FALSE);

-- 1. Spieler reicht Wunsch / Verbesserung / Fehler / Fragen-Idee ein
CREATE OR REPLACE FUNCTION public.submit_feedback(
  p_user_id UUID,
  p_category TEXT,
  p_message TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_user public.users%ROWTYPE;
  v_cat TEXT := lower(trim(coalesce(p_category, 'wish')));
  v_msg TEXT := trim(coalesce(p_message, ''));
  v_row public.feedback_items%ROWTYPE;
BEGIN
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id;
  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Spielerprofil nicht gefunden.';
  END IF;

  IF v_cat NOT IN ('wish', 'improvement', 'bug', 'question') THEN
    v_cat := 'wish';
  END IF;

  IF char_length(v_msg) < 3 THEN
    RAISE EXCEPTION 'Bitte schreibe mindestens 3 Zeichen.';
  END IF;
  IF char_length(v_msg) > 1000 THEN
    RAISE EXCEPTION 'Deine Nachricht darf höchstens 1.000 Zeichen lang sein.';
  END IF;

  INSERT INTO public.feedback_items (user_id, player_name, category, message)
  VALUES (v_user.id, v_user.name, v_cat, v_msg)
  RETURNING * INTO v_row;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_user.id;

  RETURN to_jsonb(v_row);
END;
$$;

-- 2. Eigene Einreichungen für den Spieler anzeigen
CREATE OR REPLACE FUNCTION public.get_my_feedback(
  p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  SELECT coalesce(
    jsonb_agg(
      jsonb_build_object(
        'id', f.id,
        'user_id', f.user_id,
        'player_name', f.player_name,
        'category', f.category,
        'message', f.message,
        'status', f.status,
        'priority', f.priority,
        'admin_note', f.admin_note,
        'created_at', f.created_at,
        'updated_at', f.updated_at
      )
      ORDER BY f.created_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_result
  FROM public.feedback_items f
  WHERE f.user_id = p_user_id;

  RETURN v_result;
END;
$$;

-- 3. Admin: Alle Einreichungen abrufen (offene zuerst, dann nach Priorität Hoch -> Mittel -> Niedrig)
CREATE OR REPLACE FUNCTION public.admin_list_feedback(
  p_admin_password TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(
    jsonb_agg(
      jsonb_build_object(
        'id', f.id,
        'user_id', f.user_id,
        'player_name', f.player_name,
        'category', f.category,
        'message', f.message,
        'status', f.status,
        'priority', f.priority,
        'admin_note', f.admin_note,
        'created_at', f.created_at,
        'updated_at', f.updated_at
      )
      ORDER BY
        CASE f.status WHEN 'open' THEN 0 ELSE 1 END,
        CASE f.priority WHEN 'high' THEN 0 WHEN 'medium' THEN 1 ELSE 2 END,
        f.created_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_result
  FROM public.feedback_items f;

  RETURN v_result;
END;
$$;

-- 4. Admin: Priorität, Status (open/done) oder optionale Notiz aktualisieren
CREATE OR REPLACE FUNCTION public.admin_update_feedback(
  p_admin_password TEXT,
  p_id UUID,
  p_priority TEXT DEFAULT NULL,
  p_status TEXT DEFAULT NULL,
  p_admin_note TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_row public.feedback_items%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT * INTO v_row FROM public.feedback_items WHERE id = p_id;
  IF v_row.id IS NULL THEN
    RAISE EXCEPTION 'Einreichung nicht gefunden.';
  END IF;

  IF p_priority IS NOT NULL AND p_priority NOT IN ('low', 'medium', 'high') THEN
    RAISE EXCEPTION 'Ungültige Priorität.';
  END IF;
  IF p_status IS NOT NULL AND p_status NOT IN ('open', 'done') THEN
    RAISE EXCEPTION 'Ungültiger Status.';
  END IF;

  UPDATE public.feedback_items
  SET priority = coalesce(p_priority, priority),
      status = coalesce(p_status, status),
      admin_note = CASE
        WHEN p_admin_note IS NULL THEN admin_note
        ELSE NULLIF(trim(p_admin_note), '')
      END,
      updated_at = NOW()
  WHERE id = p_id
  RETURNING * INTO v_row;

  RETURN to_jsonb(v_row);
END;
$$;

-- 5. Admin: Einreichung löschen
CREATE OR REPLACE FUNCTION public.admin_delete_feedback(
  p_admin_password TEXT,
  p_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.feedback_items WHERE id = p_id;
  RETURN FOUND;
END;
$$;

GRANT EXECUTE ON FUNCTION public.submit_feedback(UUID, TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_feedback(UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_feedback(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_feedback(TEXT, UUID, TEXT, TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_feedback(TEXT, UUID) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
