-- Announce new custom domain quizcircle.de in QuizCircle News
INSERT INTO public.app_news (title, body, source)
SELECT
  '🌐 QuizCircle jetzt unter quizcircle.de',
  E'QuizCircle hat ab sofort eine eigene, leicht zu merkende Adresse: **quizcircle.de** (auch über **www.quizcircle.de** erreichbar). Alte Lesezeichen leiten automatisch weiter – speichert euch die neue Adresse am besten direkt als Favorit oder auf dem Startbildschirm!\n\n*Hinweis:* Durch den Domain-Wechsel meldet ihr euch auf **quizcircle.de** einmalig kurz über **Profil wiederherstellen** mit eurem **Wiederherstellungscode** an – alle Spielstände, Punkte und Duelle bleiben natürlich komplett erhalten.',
  'feature'
WHERE NOT EXISTS (
  SELECT 1 FROM public.app_news WHERE title = '🌐 QuizCircle jetzt unter quizcircle.de'
);
