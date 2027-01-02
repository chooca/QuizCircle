-- Announce daily Bonus-Frage feature in QuizCircle News
INSERT INTO public.app_news (title, body, source)
SELECT
  '⭐ Tägliche Bonus-Frage (+60 Extra-Punkte)',
  'Im **ersten Solo des Tages** wird eine zufällige Frage (Zufallsthema & -schwierigkeit) zur **Bonus-Frage**! Bei richtiger Antwort gibt es **+60 Extra-Punkte**. Achtung: Wird sie mit dem Tauschjoker gewechselt, verfallen die Extra-Punkte. Deine Bilanz findest du im Spielerprofil unter *DEINE STATISTIK*.',
  'feature'
WHERE NOT EXISTS (
  SELECT 1 FROM public.app_news WHERE title = '⭐ Tägliche Bonus-Frage (+60 Extra-Punkte)'
);
