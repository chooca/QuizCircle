# QuizCircle – Quiz für Friends&Family

Eine moderne, mobile-first **Quizduell-Webapp** für Familie, Freunde und Bekannte.  
Das Frontend ist eine **100 % statische Single-Page-Application (Vite + React + TypeScript + Tailwind CSS)** für das kostenlose Hosting auf **GitHub Pages**, kombiniert mit **Supabase (PostgreSQL + RLS + `SECURITY DEFINER` RPCs + Edge Function `auth-gateway`)** als kostenlosem Serverless-Backend.

---

## Features im Überblick

- **Geschlossener Zugang & Profilverwaltung**
  - Zugangscode- und Login-Prüfung über die IP-rate-limitierte Supabase Edge Function **`auth-gateway`** (5 Fehlversuche / 15 Min. Sperre pro gehashter Client-IP).
  - Eindeutiger Spielername (nachträglich im Profil änderbar), optionale E-Mail-Adresse mit Opt-in (nachträglich eintrag-, änder- oder löschbar).
  - **12-stelliger Wiederherstellungscode** (`XXXX-XXXX-XXXX`, 60-Bit Entropie) für neue Spieler und Admin-Neugenerierungen (bestehende 8-stellige Codes bleiben weiterhin gültig) – dient gleichzeitig als serverseitiges Authentifizierungs-Token für alle Spieler-Aktionen.
  - **Privatsphäre im UI:** Zugangs- und Wiederherstellungscodes sind in der Eingabe und im Spielerprofil standardmäßig maskiert und lassen sich per **Auge-Icon** ein- und ausblenden.
  - Freunde per **WhatsApp oder E-Mail einladen** inkl. Referral-Tracking (`invited_by`).
  - **Account löschen** direkt im Spielerprofil.

- **Tägliche Quiz-Challenge (`/daily`)**
  - Einmal pro Tag (`Europe/Berlin`) **5 identische Fragen** aus allen aktiven Standardthemen (**2× leicht, 2× mittel, 1× schwer**, ohne Wiederholungen aus den letzten 30 Tagen).
  - **`1.5×` Punkte-Multiplikator** + serverseitiger Speed-Bonus.
  - **3-Tage-Streak:** Bei Teilnahme an 3 aufeinanderfolgenden Tagen gibt es automatisch **+200 Bonuspunkte** (`daily_bonus`). Danach startet die nächste Serie wieder bei Tag 1 (ebenso nach einem ausgelassenen Tag).
  - Ohne eigene Tagesrangliste – es wird nur die Anzahl der heutigen Teilnehmer angezeigt.

- **Spielmodi (Solo & Duell)**
  - **Schnellrunde (Solo):** 6 Fragen sofort ohne Wartezeit spielbar.
  - **Mixed-Streak (Solo):** Bei *Gemischte Schwierigkeit + Alle Standardthemen* bringen **5 richtige Antworten in Folge** (auch rundenübergreifend) **+25 % Extrapunkte** auf die 5er-Serie.
  - **Duell (1:1):** Asynchrones Duell (beide Spieler können unabhängig voneinander spielen) mit **+25 Bonuspunkten** für den Gesamtsieg, 48h-Inaktivitätsregel und optionaler 24h-Abschluss-Ankündigung (inkl. WhatsApp-Erinnerung), sowie Aufgeben / Zurückziehen / Ablehnen. **Bei Aufgabe oder langer Inaktivität gehen die im Duell erspielten Punkte verloren.**
  - **Wählbare Duell-Modi:**
    - **Individuell:** 3 Runden à 5 Fragen (Themen frei wählbar)
    - **Rundreise:** 3 Runden à 5 Fragen (Zufallsthemen aus Standardthemen, `1.5×` Punkte)
    - **Blitz-Duell:** 1 Runde à 8 Fragen (1 Thema, schnelle Entscheidung)
  - **Revanche-Button & Badges:** Auf abgeschlossenen Duellen werden Modus und Schwierigkeit angezeigt; per Klick auf **Revanche** startet sofort ein Rückspiel in denselben Einstellungen. Leere `0:0`-Aufgaben ohne Punkte werden automatisch bereinigt.

- **Aufklappbares Fragen-Review & PDF-Export**
  - Direkt nach jeder **Solo-Runde**, **Duell-Runde** und **Täglichen Challenge** lässt sich das **Fragen-Review** aufklappen – inkl. Fragetext, eigener Antwort (falls falsch), richtiger Lösung und Erklärung.
  - Über **„Als PDF speichern“** kann das Review **100 % lokal im Browser** als A4-PDF heruntergeladen werden (`jspdf`, lazy-loaded – **keine Speicherung auf dem Server**). Das Review steht nur direkt nach Abschluss der jeweiligen Runde zur Verfügung.

- **Spielerprofil & „DEINE STATISTIK“ (zuklappbar)**
  - Kompakte, gemeinsam zuklappbare Übersicht im Profil mit:
    - **Mixed-Streak (Solo)** (Aktuell, Bestwert, 5er-Streaks)
    - **Duell-Bilanz** (Gespielt, Gewonnen, Unentschieden, Verloren, Siegquote %)
    - **Fragen nach Schwierigkeit** (Leicht / Mittel / Schwer inkl. Trefferquote)
    - **Antworten (Tempo)** (Schnellste richtige Antwort & Durchschnittszeit – serverseitig gemessen)
    - **Themen – Stärken & Schwächen** (Top 3 & ausbaufähige Kategorien)
    - **Tägliche Challenge** (Teilnahmen, 3er-Serien, Richtige, aktueller Streak)
  - **Erhaltene Herzen** als eigene, ebenfalls zuklappbare History.

- **Themen, Spezialthemen, Multiplikatoren & Schwierigkeitsgrad**
  - Aktuell **7.484 Fragen in 46 aktiven Kategorien** (farblich und räumlich getrennt):
    - **Standardthemen (21 – 3.300 Fragen):** *Allgemeinwissen*, *Erdkunde*, *Film & Serien*, *Geschichte*, *Küche & Kulinarik*, *Kunst & Kultur*, *Literatur*, *Medien & Gesellschaft*, *Mensch & Gesundheit*, *Mobilität & Architektur*, *Musik*, *Politik*, *Recht*, *Religionen & Mythen*, *Spielkultur*, *Sport*, *Sprache & Redewendungen*, *Technik & Digitales*, *Tiere & Natur*, *Wirtschaft & Finanzen*, *Wissenschaft*
    - **Spezialthemen & Kids (25 – 4.184 Fragen):** *80er Kult & NDW*, *90s Tones*, *Allet Berlin!*, *Alltag & Kurioses*, *Booktok*, *Challenger*, *Deep-Lore*, *Der Orden des Wissens*, *Englischtest*, *English for Kids*, *Facts for Kids*, *Griechische Mythologie*, *Hoops & Strings*, *Jugendsprache*, *Kids 6-8 J.*, *Kneipenquiz*, *König Fußball*, *Leseratten*, *Let’s Party*, *NaWi für Profis*, *Nostalgie-Quiz*, *Quiz for Kids*, *Quiz für Cleverle*, *Weltreise*, *Werbung & Marken-Mythen*
  - **Drei Punktemodi:**
    - Einzelthema: **`1.0×` Punkte**
    - **Mix aus 10 Themen** (frei wählbar oder *10 zufällig*): **`1.2×` Punkte**
    - Gemischte Fragen (Alle Standardthemen): **`1.5×` Punkte**
  - **Wählbarer Schwierigkeitsgrad (Solo & Duell):** `Alle (Gemischt)`, `Leicht (10 P.)`, `Mittel (20 P.)`, `Schwer (30 P.)`.
  - **Anti-Wiederholungs-System:** Fragen kommen erst wieder dran, wenn der gewählte Pool durchgespielt wurde (mit Hinweis).

- **Wertung, Timer, Highscores & Wünsche**
  - **45 Sekunden** pro Frage mit visuellem Countdown-Balken und **serverseitiger Zeitmessung** (`public.question_attempts`, inkl. fairer Netzwerk-Toleranz).
  - **Speed-Bonus:** bis zu **+5 Punkte** bei richtiger Antwort unter 10 Sekunden.
  - **Highscores (`Europe/Berlin`):** Tabs für **Tag**, **Woche**, **Monat** (Standard), **Jahr**, **Gesamt** + **Saison-System** (Soft-Reset ohne Datenverlust, „Ewige Bestenliste“ bleibt abrufbar).
  - **Herzen ❤️:** Einmal pro Tag pro Spieler mit kurzer Nachricht versendbar.
  - **Wünsche & Verbesserungen:** Direkt aus der App einreichen & Status verfolgen.
  - **Dark Mode:** Hell-/Dunkelmodus oben rechts umschaltbar.

- **Sicherer Admin-Bereich**
  - Login über `auth-gateway` (`admin_login_ip`) mit bcrypt-Passwortprüfung und **256-Bit Session-Token** (2 Std. TTL, nur SHA-256-Hash in `public.admin_sessions`).
  - Fragen suchen, filtern, anlegen, bearbeiten, löschen & Kategorien verwalten.
  - **Massen-Import (CSV & JSON)** und **Backup-Export (CSV & JSON)** mit Formula-Injection-Schutz (`CWE-1236`).
  - **Spieler- & Zugangsverwaltung:** Suchen, Bearbeiten, Löschen, neuen **12-stelligen** Wiederherstellungscode einmalig generieren (alte Codes sind gehasht und nicht im Klartext abrufbar), E-Mail-Opt-in-CSV-Export.
  - **Wünsche-Tab**, **Saison-Soft-Reset** und **harter Punkte-Reset** (abgesichert durch Passwort + `RESET`-Bestätigung).

---

## Sicherheitsmodell

Eine vollständige Übersicht und den Meldeweg für Sicherheitslücken findest du in [`SECURITY.md`](SECURITY.md).

- **100 % statisches Frontend:** Keine Secrets oder Standard-Zugangsdaten im Repository; `supabase/schema.sql` nutzt Platzhalter, Live-Keys laufen über GitHub Secrets (`VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`).
- **Row Level Security (RLS)** auf **allen** Tabellen in `public`.
- **Gehashte Zugangsdaten:**
  - Admin-Passwort und Gruppen-Zugangscode als **bcrypt-Hash** (`pgcrypto`).
  - Spieler-Wiederherstellungscodes ausschließlich als **SHA-256-Hash** (`users.recovery_code_hash`).
  - Admin-Sitzungen als zufällige **256-Bit Tokens** (nur SHA-256-Hash in `public.admin_sessions`).
- **IP-basiertes Rate Limiting ohne globalen Reset:**
  - Sämtliche Anmelde- und Code-Prüfungen laufen über die Supabase Edge Function `auth-gateway` (`5 Fehlversuche / 15 Min. Sperre` pro gehashter Client-IP).
  - Direkte `anon`/`authenticated`-Ausführung der alten Auth-RPCs ist entzogen (`REVOKE EXECUTE`).
- **Serverseitige Punkte & Zeitmessung:** Antwortprüfung, Multiplikatoren, Streak-/Daily-Boni, Anti-Doppelbuchung und Antwortzeiten (`public.question_attempts`) werden vollständig serverseitig abgesichert.
- **GitHub Security:** Private vulnerability reporting, Dependabot security updates, Secret scanning, Push protection und CodeQL sind aktiviert.

---

## Projektstruktur

```text
QuizCircle/
├── .github/workflows/deploy.yml          # Automatisches GitHub-Pages-Deployment
├── public/
│   ├── .nojekyll                         # Verhindert Jekyll-Verarbeitung auf GitHub Pages
│   └── favicon.svg                       # QuizCircle-Logo
├── supabase/
│   ├── functions/auth-gateway/index.ts   # Edge Function für IP-basiertes Rate Limiting
│   ├── schema.sql                        # Basis-Schema (Platzhalter für Zugangsdaten)
│   └── migrations/                       # Alle idempotenten Migrationen & Fragen-Pakete
├── src/
│   ├── components/                       # Layout, QuizEngine, TopicPicker, DifficultyPicker, Modals
│   ├── lib/                              # Supabase-Client, API-Wrapper, CSV, Scoring, Storage, Theme
│   ├── views/                            # Onboarding, Home, Solo, DailyChallenge, Duels, Leaderboard, Admin
│   ├── config.ts                         # Zentrale Spiel- & Supabase-Konfiguration
│   ├── types.ts                          # TypeScript-Typen
│   ├── App.tsx                           # HashRouter & Session-Verwaltung
│   └── index.css                         # Tailwind-Styles & Farbschema
├── SECURITY.md                           # Sicherheitsrichtlinie & Meldeprozess
├── SPIELANLEITUNG.md                     # Ausführliche Spielanleitung
├── index.html
├── tailwind.config.js
└── vite.config.ts                        # base: './' für GitHub-Pages-Unterpfade
```

---

## Einrichtung (Schritt für Schritt)

### 1. Supabase-Projekt anlegen & Datenbank einrichten
1. Erstelle ein kostenloses Projekt auf [supabase.com](https://supabase.com).
2. Trage in `supabase/schema.sql` **eigene** Werte für den initialen Gruppen-Zugangscode und das Admin-Passwort ein (statt der Platzhalter).
3. Führe im **SQL-Editor** zuerst `supabase/schema.sql` aus und anschließend alle gewünschten Migrationen aus `supabase/migrations/` in chronologischer Reihenfolge (inkl. `2026-12-29_security_hardening_v2.sql` bis `v5`, `2026-12-30_daily_challenge.sql` usw.).
4. Deploye die Edge Function `supabase/functions/auth-gateway/index.ts` (mit `verify_jwt = false`).
5. Kopiere unter **Project Settings → API** die **Project URL** und den **Publishable / Anon Key**.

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
