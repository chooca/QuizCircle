# QuizCircle Project Guidelines

## Announce New Features in QuizCircle News
Whenever you add a new feature or noticeable user-facing change to **QuizCircle**:
1. Insert a matching announcement into `public.app_news` in Supabase with `source = 'feature'`, a short German `title` (optional emoji, **never** repeating badge prefixes like `Neues Thema:`, `Neues Feature:`, or `Aufstockung:`), and a concise German `body` (supports `**bold**`, `*italic*`, line breaks, and emojis).
2. Guard the insert with `WHERE NOT EXISTS (SELECT 1 FROM public.app_news WHERE title = ...)` so it is idempotent.
3. Add a corresponding SQL migration file under `supabase/migrations/YYYY-MM-DD_news_<feature>.sql`.
4. Do **not** mention admin-only features or admin statistics in player-facing News or game guides (`src/components/HelpModal.tsx`, `SPIELANLEITUNG.md`).
