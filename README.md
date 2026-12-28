# QuizCircle – Quiz für Friends&Family

Eine moderne, mobile-first **Quizduell-Webapp** für Familie, Freunde und Bekannte.  
Das Frontend ist eine **100 % statische Single-Page-Application (Vite + React + TypeScript + Tailwind CSS)** für das kostenlose Hosting auf **GitHub Pages**, kombiniert mit **Supabase (PostgreSQL + RLS + `SECURITY DEFINER` RPCs)** als kostenlosem Serverless-Backend.

---

## Features im Überblick

- **Geschlossener Zugang & Profilverwaltung**
  - Zugangscode-Prüfung serverseitig über Supabase RPC (`verify_group_code`).
  - Eindeutiger Spielername (nachträglich im Profil änderbar), optionale E-Mail-Adresse mit Opt-in (nachträglich eintrag-, änder- oder löschbar).
  - Automatischer 8-stelliger **Wiederherstellungscode** zum Übertragen des Spielstands auf andere Geräte – dient gleichzeitig als serverseitiges Authentifizierungs-Token für alle Spieler-Aktionen.
  - Freunde per **WhatsApp oder E-Mail einladen** inkl. Referral-Tracking (`invited_by`).
  - Speicherung der letzten Aktivität (`last_active_at`).

- **Spielmodi (Solo & Duell)**
  - **Schnellrunde (Solo):** 6 Fragen sofort ohne Wartezeit spielbar.
  - **Duell (1 gegen 1):** Asynchrones Duell (beide Spieler können unabhängig voneinander spielen) mit **+25 Bonuspunkten** für den Gesamtsieg, 48h-Inaktivitätsregel und optionaler 24h-Abschluss-Ankündigung (inkl. WhatsApp-Erinnerung), sowie Aufgeben / Zurückziehen / Ablehnen.
  - **Wählbare Duell-Modi:**
    - **Individuell:** 3 Runden à 5 Fragen (Themen frei wählbar)
    - **Rundreise:** 3 Runden à 5 Fragen (Zufallsthemen, `1.5×` Punkte)
    - **Blitz-Duell:** 1 Runde à 8 Fragen (1 Thema / Mix, schnelle Entscheidung)

- **Themen, Spezialthemen, Multiplikatoren & Schwierigkeitsgrad**
  - Aktuell **2.414 Fragen in 22 Kategorien** (farblich und räumlich getrennt):
    - **Spezialthemen (8):** *80er Kult & NDW*, *90s Tones*, *Allet Berlin!*, *Alltag & Kurioses*, *Quiz for Kids*, *Kneipenquiz*, *Weltreise*, *Werbung & Marken-Mythen*
    - **Standardthemen (14):** *Allgemeinwissen*, *Erdkunde*, *Film & Serien*, *Geschichte*, *Küche & Kulinarik*, *Kunst & Kultur*, *Literatur*, *Musik*, *Naturwissenschaften*, *Politik*, *Recht*, *Sport*, *Technik & Digitales*, *Wissenschaft*
  - **Drei Punktemodi:**
    - Einzelthema: **`1.0×` Punkte**
    - **Mix aus 8 Kategorien** (frei wählbar oder *8 zufällig*): **`1.2×` Punkte**
    - Gemischte Fragen (Alle Themen): **`1.5×` Punkte**
  - **Wählbarer Schwierigkeitsgrad (Solo & Duell):** `Alle (Gemischt)`, `Leicht (10 P.)`, `Mittel (20 P.)`, `Schwer (30 P.)`. Im Duell legt der Herausforderer Modus & Schwierigkeitsgrad fest; beide erhalten exakt dieselben Fragen.
  - **Anti-Wiederholungs-System:** Fragen kommen erst wieder dran, wenn der gewählte Pool durchgespielt wurde (mit Hinweis).

- **Wertung, Timer & UX**
  - **45 Sekunden** pro Frage mit visuellem Countdown-Balken (kinder- & lesefreundlich, serverseitig abgesichert).
  - Speed-Bonus (bis zu **+5 Punkte** bei richtiger Antwort unter 5 Sekunden).
  - Mobile-First-Layout ohne horizontales Scrollen, iOS-Safari-Zoom-Schutz, Frage & alle 4 Antworten passen kompakt auf einen Bildschirm, automatisches Hochscrollen und Reset von Button-Fokus/Hover bei jeder neuen Frage.

- **Highscores (`Europe/Berlin`)**
  - Tabs: **Tag**, **Woche**, **Monat** (Standard), **Jahr**, **Gesamt**.
  - Kompakte Smartphone-Ansicht ohne seitliches Scrollen.
  - **Saison-System (Soft-Reset):** Bei Bedarf startet die Rangliste ohne Datenverlust neu; ältere Punkte bleiben in der **„Ewigen Bestenliste“** abrufbar.

- **Wünsche & Verbesserungen**
  - Spieler können jederzeit Ideen, Wünsche, Fragen-Vorschläge oder Fehler melden (über die Startseite oder im Profil) und den Status inkl. optionaler Admin-Antwort verfolgen.

- **Sicherer Admin-Bereich**
  - Passwortprüfung serverseitig per PostgreSQL (`pgcrypto` / bcrypt); Passwort direkt im Admin-Bereich änderbar.
  - Fragen suchen, filtern, anlegen, bearbeiten, löschen & neue Kategorien verwalten.
  - **Massen-Import (CSV & JSON)** mit automatischer Kategorien-Anlage, Vorschau & Muster-CSV-Download sowie **Backup-Export (CSV & JSON)** mit Formula-Injection-Schutz.
  - **Spieler- & Zugangsverwaltung:** Suchen, Bearbeiten, Löschen, Wiederherstellungscode neu erzeugen, E-Mail-Opt-in-CSV-Export und individuelle E-Mail-Vorlagen.
  - **Wünsche-Tab:** Prioritäten (*Hoch / Mittel / Niedrig*), Abhaken (*Offen / Erledigt*), optionale Antwort/Notiz & Löschen.
  - **Saison-Soft-Reset** und **harter Punkte-Reset** (mit optionalen Checkboxen für laufende Duelle & Fragen-Verlauf, abgesichert durch Admin-Passwort + `RESET`-Bestätigung).

---

## Sicherheitsmodell

- **100 % statisches Frontend:** Keine Secrets oder Admin-Passwörter im Repository; nur `VITE_SUPABASE_URL` und `VITE_SUPABASE_ANON_KEY` (über GitHub Secrets).
- **Row Level Security (RLS)** auf allen Tabellen in `public`.
- **Serverseitige Authentifizierung:**
  - Alle `admin_*`-RPCs prüfen `_assert_admin(p_admin_password)` per bcrypt (`pgcrypto`).
  - Alle spielerbezogenen RPCs prüfen `_assert_player(p_user_id, p_recovery_code)` – niemand kann im Namen eines anderen Spielers handeln oder fremde Duelle/Punkte manipulieren.
  - Interne Hilfsfunktionen (`_assert_admin`, `_assert_player`, `_generate_recovery_code`, `finalize_expired_duel`) sind für `PUBLIC`, `anon` und `authenticated` gesperrt.
  - Alle `SECURITY DEFINER`- und Hilfsfunktionen besitzen ein festes `search_path = public, extensions`.
  - Anti-Farming-Schutz in `submit_answer` verhindert doppelte Punktevergabe derselben Frage im Solo-Modus.
  - CSV-Exporte sind gegen **Formula Injection (`CWE-1236`)** abgesichert.

---

## Projektstruktur

```text
quizduell-gruppe/
├── .github/workflows/deploy.yml   # Automatisches GitHub-Pages-Deployment
├── public/
│   ├── .nojekyll                  # Verhindert Jekyll-Verarbeitung auf GitHub Pages
│   └── favicon.svg                # QuizCircle-Logo
├── supabase/
│   ├── schema.sql                 # Basis-Schema (Tabellen, RLS, RPCs, Startdaten)
│   └── migrations/                # Alle idempotenten Erweiterungen & Fragen-Pakete
├── src/
│   ├── components/                # Layout, QuizEngine, TopicPicker, DifficultyPicker, Modals
│   ├── lib/                       # Supabase-Client, API-Wrapper, CSV-Import/Export, Scoring, Storage
│   ├── views/                     # Onboarding, Home, Solo, Duels, Leaderboard, Admin
│   ├── config.ts                  # Zentrale Spiel- & Supabase-Konfiguration
│   ├── types.ts                   # TypeScript-Typen
│   ├── App.tsx                    # HashRouter & Session-Verwaltung
│   └── index.css                  # Tailwind-Styles & Farbschema
├── index.html
├── tailwind.config.js
└── vite.config.ts                 # base: './' für GitHub-Pages-Unterpfade
```

---

## Einrichtung (Schritt für Schritt)

### 1. Supabase-Projekt anlegen & Datenbank einrichten
1. Erstelle ein kostenloses Projekt auf [supabase.com](https://supabase.com).
2. Führe im **SQL-Editor** zuerst `supabase/schema.sql` aus und anschließend alle gewünschten Migrationen aus `supabase/migrations/` in chronologischer Reihenfolge.
3. Kopiere unter **Project Settings → API** die **Project URL** und den **Publishable / Anon Key**.
4. **Wichtig:** Ändere direkt nach dem ersten Login sowohl den initialen Gruppen-Zugangscode als auch das initiale Admin-Passwort im Admin-Bereich!

### 2. Auf GitHub veröffentlichen & Secrets setzen
1. Pushe das Repository nach GitHub (`main`-Branch).
2. Hinterlege unter **Settings → Secrets and variables → Actions** zwei Secrets:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
3. Aktiviere unter **Settings → Pages** als Quelle **GitHub Actions**.
4. Bei jedem Push auf `main` baut und veröffentlicht `.github/workflows/deploy.yml` die App automatisch.

### 3. Lokale Entwicklung
```bash
npm install
cp .env.example .env   # VITE_SUPABASE_URL & VITE_SUPABASE_ANON_KEY eintragen
npm run dev
```

Produktions-Build prüfen:
```bash
npm run build
```
