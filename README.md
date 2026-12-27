# Quizrunde – Geschlossenes Gruppen-Quizduell

Eine vollständige, produktionsreife **Quizduell-Webapp** für Familie, Freunde, Bekannte oder Kollegen.  
Das Frontend ist eine **100 % statische Single-Page-Application (Vite + React + TypeScript + Tailwind CSS)** für das kostenlose Hosting auf **GitHub Pages**, kombiniert mit **Supabase (PostgreSQL + RPC + RLS)** als kostenlosem Serverless-Backend.

---

## Features im Überblick

- **Geschlossener Zugang & Profil-Persistenz**
  - Zugangscode-Prüfung über Supabase RPC (`verify_group_code`).
  - Eindeutiger Spielername, optional E-Mail mit Opt-in-Checkbox für Update-Infos.
  - Automatischer 8-stelliger **Wiederherstellungscode** zum Übertragen des Spielstands auf andere Geräte.
- **Zwei Spielmodi**
  - **Quizduell (1 vs. 1):** Asynchrones Duell über 4 Runden à 3 Fragen. Beide Spieler wählen abwechselnd das Thema und erhalten exakt dieselben 3 Fragen. **+25 Bonuspunkte** für den Gesamtsieg.
  - **Schnellrunde (Solo-Highscore):** Sofort spielbare 6-Fragen-Runde ohne Wartezeit.
- **Themenwahl, Multiplikator & Anti-Wiederholung**
  - Einzelthema (`1.0×` Punkte) oder **Gemischte Fragen (`1.5×` Punkte)**.
  - **Anti-Wiederholungs-Filter:** Fragen kommen erst wieder dran, wenn der gesamte Pool eines Themas durchgespielt wurde (mit Hinweis).
- **Wertung & Timer**
  - 45 Sekunden pro Frage mit visuellem Countdown-Balken.
  - Leicht = 10 P., Mittel = 20 P., Schwer = 30 P.
  - Speed-Bonus (bis zu **+5 Punkte** bei richtiger Antwort unter 5 Sekunden).
- **Highscores (`Europe/Berlin`)**
  - Tagessieger, Wochensieger (Mo 00:00 – So 23:59), Monatssieger, Jahressieger & All-Time.
- **Sicherer Admin-Bereich**
  - Passwortprüfung serverseitig per PostgreSQL (`pgcrypto` / `crypt()`).
  - Fragen anlegen, suchen, filtern, bearbeiten & löschen; neue Themen erstellen.
  - **Massen-Import (CSV & JSON)** mit Unterstützung für deutsches Excel (`;`), Komma (`,`), UTF-8-Umlaute, Vorschau-Tabelle & Muster-CSV-Download.
  - Gruppen-Zugangscode ansehen & ändern.
  - Spieler mit E-Mail-Opt-in einsehen & als CSV exportieren.

---

## Projektstruktur

```text
quizduell-gruppe/
├── .github/workflows/deploy.yml   # Automatisches GitHub-Pages-Deployment
├── public/.nojekyll               # Verhindert Jekyll-Verarbeitung auf GitHub Pages
├── supabase/schema.sql            # Komplettes DB-Schema, RLS, RPCs & 20 Beispielfragen
├── src/
│   ├── config.ts                  # Zentrale Konfiguration (VITE_SUPABASE_*)
│   ├── types.ts                   # TypeScript-Typen
│   ├── App.tsx                    # HashRouter & Einstiegspunkt
│   ├── lib/                       # Supabase-Client, RPC-API, CSV/JSON-Parser, Storage
│   ├── components/                # Layout, QuizEngine, TopicPicker, ProfileModal, SetupNotice
│   └── views/                     # Onboarding, Home, Solo, Duels, Leaderboard, Admin
├── .env.example
├── vite.config.ts                 # base: "./" für GitHub-Pages-Unterpfade
└── README.md
```

---

## Schritt-für-Schritt-Einrichtung

### 1. Kostenloses Supabase-Projekt anlegen & Datenbank einrichten

1. Gehe zu [supabase.com](https://supabase.com), melde dich an und klicke auf **New Project**.
2. Vergib einen Projektnamen und ein sicheres Datenbank-Passwort und wähle eine nahe Region (z. B. **Central EU – Frankfurt**).
3. Öffne links im Menü den **SQL Editor** → **New query**.
4. Kopiere den gesamten Inhalt der Datei [`supabase/schema.sql`](supabase/schema.sql) in das Editor-Feld und klicke auf **Run**.
   - Dabei werden alle 7 Tabellen, Indizes, RLS-Policies, `SECURITY DEFINER`-RPC-Funktionen, 4 Start-Themen und 20 deutsche Beispielfragen automatisch angelegt.
5. **Wichtige Initial-Zugangsdaten (sofort nach dem Start ändern!):**
   - Gruppen-Zugangscode: `FAMILIE2026` (änderbar im Admin-Bereich der App)
   - Admin-Passwort: `Admin2026!` (änderbar direkt in Supabase per SQL):
     ```sql
     UPDATE public.app_settings
     SET value = crypt('DEIN-NEUES-SICHERES-PASSWORT', gen_salt('bf')),
         updated_at = NOW()
     WHERE key = 'admin_password_hash';
     ```
6. Kopiere dir unter **Project Settings → API** folgende zwei Werte:
   - **Project URL** (`https://xxxxx.supabase.co`)
   - **anon public key** (dieser Schlüssel ist für das Frontend vorgesehen; alle sensiblen Daten sind über RLS und RPC geschützt)

---

### 2. Code auf GitHub hochladen & Secrets hinterlegen

1. Erstelle auf GitHub ein neues Repository (z. B. `quizrunde`) – es kann **öffentlich** sein, da keine Passwörter oder Geheimnisse im Code liegen.
2. Lade den Projektinhalt auf den Branch `main` hoch:
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Quizrunde Webapp"
   git branch -M main
   git remote add origin https://github.com/<DEIN-USER>/<DEIN-REPO>.git
   git push -u origin main
   ```
3. Öffne im GitHub-Repository **Settings → Secrets and variables → Actions**.
4. Lege zwei **New repository secret** an:
   - `VITE_SUPABASE_URL` → deine Supabase Project URL
   - `VITE_SUPABASE_ANON_KEY` → dein Supabase `anon public` Key

---

### 3. GitHub Pages aktivieren

1. Gehe im GitHub-Repository zu **Settings → Pages**.
2. Wähle unter **Build and deployment → Source** den Eintrag **GitHub Actions**.
3. Starte den Workflow ggf. einmalig unter **Actions → Deploy to GitHub Pages → Run workflow** (bei jedem weiteren Push auf `main` läuft er automatisch).
4. Nach ca. 1 Minute ist deine App unter folgender Adresse live erreichbar:
   ```text
   https://<DEIN-USER>.github.io/<DEIN-REPO>/
   ```

---

## Lokale Entwicklung

```bash
cp .env.example .env
# Trage VITE_SUPABASE_URL und VITE_SUPABASE_ANON_KEY in .env ein

npm install
npm run dev
```

Produktions-Build prüfen:

```bash
npm run build
npm run preview
```

---

## Hinweise zur Sicherheit

- Es befinden sich **keine** Admin-Passwörter, Service-Role-Keys oder Gruppen-Codes im Frontend-Code.
- **Row Level Security (RLS)** ist auf allen Tabellen aktiviert; anonyme Clients können `app_settings` und `users` (inkl. E-Mail-Adressen und Wiederherstellungscodes) nicht direkt auslesen.
- Admin-Aktionen prüfen das übermittelte Passwort bei **jeder** RPC-Anfrage serverseitig gegen den bcrypt-Hash in PostgreSQL.
