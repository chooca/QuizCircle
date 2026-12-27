-- Mischt die Antwort-Positionen (option_a..option_d) aller Fragen einmalig sauber durch
-- und verteilt correct_option gleichmäßig auf A, B, C und D (~25 % pro Buchstabe).
-- Garantiert, dass der Text der richtigen Antwort sowie alle 3 Distraktoren exakt erhalten bleiben.

DO $$
DECLARE
  v_rec RECORD;
  v_idx INTEGER := 0;
  v_letters CHAR(1)[] := ARRAY['A', 'B', 'C', 'D'];
  v_target_pos INTEGER;
  v_target_letter CHAR(1);
  v_correct_text TEXT;
  v_wrongs TEXT[];
  v_shuffled_wrongs TEXT[];
  v_final TEXT[];
  v_w_idx INTEGER;
  v_pos INTEGER;
BEGIN
  FOR v_rec IN
    SELECT id, option_a, option_b, option_c, option_d, correct_option
    FROM public.questions
    ORDER BY md5(id::text || '-quizcircle-shuffle-2026')
  LOOP
    -- Zielposition gleichmäßig rotierend auf A, B, C, D verteilen (0..3)
    v_target_pos := (v_idx % 4) + 1;
    v_target_letter := v_letters[v_target_pos];

    -- Richtigen Antworttext und die 3 falschen Antworttexte extrahieren
    CASE v_rec.correct_option
      WHEN 'A' THEN
        v_correct_text := v_rec.option_a;
        v_wrongs := ARRAY[v_rec.option_b, v_rec.option_c, v_rec.option_d];
      WHEN 'B' THEN
        v_correct_text := v_rec.option_b;
        v_wrongs := ARRAY[v_rec.option_a, v_rec.option_c, v_rec.option_d];
      WHEN 'C' THEN
        v_correct_text := v_rec.option_c;
        v_wrongs := ARRAY[v_rec.option_a, v_rec.option_b, v_rec.option_d];
      WHEN 'D' THEN
        v_correct_text := v_rec.option_d;
        v_wrongs := ARRAY[v_rec.option_a, v_rec.option_b, v_rec.option_c];
    END CASE;

    -- Auch die 3 falschen Antworten deterministisch durchmischen
    SELECT array_agg(w ORDER BY md5(v_rec.id::text || '-w-' || ord::text))
    INTO v_shuffled_wrongs
    FROM unnest(v_wrongs) WITH ORDINALITY AS t(w, ord);

    -- Neues 4er-Array zusammensetzen
    v_final := ARRAY['', '', '', ''];
    v_w_idx := 1;
    FOR v_pos IN 1..4 LOOP
      IF v_pos = v_target_pos THEN
        v_final[v_pos] := v_correct_text;
      ELSE
        v_final[v_pos] := v_shuffled_wrongs[v_w_idx];
        v_w_idx := v_w_idx + 1;
      END IF;
    END LOOP;

    UPDATE public.questions
    SET option_a = v_final[1],
        option_b = v_final[2],
        option_c = v_final[3],
        option_d = v_final[4],
        correct_option = v_target_letter
    WHERE id = v_rec.id;

    v_idx := v_idx + 1;
  END LOOP;
END;
$$;

NOTIFY pgrst, 'reload schema';
