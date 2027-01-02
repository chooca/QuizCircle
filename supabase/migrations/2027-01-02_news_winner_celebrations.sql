-- Announce period winner confetti celebrations in QuizCircle News
INSERT INTO public.app_news (title, body, source)
SELECT
  '🎉 Sieger-Würdigung mit Konfettiregen',
  'Wer einen **Tagessieg**, **Wochensieg**, **Monatssieg** oder **Jahressieg** einfährt, wird ab sofort mit einem eigenen **Konfettiregen** und passender Joker-Übersicht gefeiert – garantiert nur *einmal pro Sieg*, auch beim Wechsel zwischen Handy und PC!',
  'feature'
WHERE NOT EXISTS (
  SELECT 1 FROM public.app_news WHERE title = '🎉 Sieger-Würdigung mit Konfettiregen'
);
