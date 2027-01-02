import React, { useState } from 'react';
import {
  X,
  HelpCircle,
  Zap,
  Flame,
  Swords,
  Timer,
  RefreshCw,
  Sparkles,
  Ban,
  Trophy,
  Heart,
  Share2,
  KeyRound,
  Moon,
  CalendarCheck2,
  BarChart3,
  BookOpen,
  Bot,
  Activity,
  Vote,
  Users,
  ChevronDown,
  ChevronUp,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { ContactInquiryForm } from './ContactInquiryForm';
import { ChampionCrown } from './ChampionCrown';

interface HelpModalProps {
  onClose: () => void;
}

type HelpSectionKey =
  | 'auth'
  | 'daily'
  | 'solo'
  | 'duel'
  | 'scoring'
  | 'rewards'
  | 'extras';

export const HelpModal: React.FC<HelpModalProps> = ({ onClose }) => {
  const [openSections, setOpenSections] = useState<Partial<Record<HelpSectionKey, boolean>>>({});
  const toggleSection = (key: HelpSectionKey) =>
    setOpenSections((prev) => ({ ...prev, [key]: !prev[key] }));

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/50 p-4 backdrop-blur-sm"
      role="dialog"
      aria-modal="true"
      aria-labelledby="help-modal-title"
      onClick={(e) => {
        if (e.target === e.currentTarget) onClose();
      }}
    >
      <div className="max-h-[90vh] w-full max-w-lg overflow-y-auto rounded-2xl border border-borderline bg-white p-5 shadow-xl sm:p-6 animate-fade-in">
        {/* Header */}
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-brand-soft text-brand-dark">
              <HelpCircle className="h-5 w-5" />
            </div>
            <div>
              <h2 id="help-modal-title" className="text-lg font-extrabold text-ink">
                Spielanleitung
              </h2>
              <p className="text-xs text-ink-muted">
                {APP_CONFIG.appName} – {APP_CONFIG.appTagline}
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1.5 text-ink-subtle transition-colors hover:bg-slate-100 hover:text-ink"
            aria-label="Anleitung schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="mt-5 space-y-4 text-xs leading-relaxed text-ink-muted sm:text-sm">
          {/* Kontaktformular oben */}
          <ContactInquiryForm
            defaultOpen={false}
            idPrefix="help"
            title="Kontaktformular"
            description="Fragen, Probleme oder Anliegen direkt und spam-geschützt an den Betreiber senden (keine E-Mail im Quelltext)."
          />

          {/* Anmelden */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <button
              type="button"
              onClick={() => toggleSection('auth')}
              aria-expanded={Boolean(openSections.auth)}
              className="flex w-full items-center justify-between gap-2 text-left"
            >
              <span className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
                <KeyRound className="h-4 w-4 text-brand" />
                <span>Anmelden &amp; Code</span>
              </span>
              {openSections.auth ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
              )}
            </button>
            {openSections.auth && (
              <p className="mt-2">
                Mit dem <strong>Gruppen-Zugangscode</strong> und deinem Namen startest du sofort.
                Hebe deinen persönlichen <strong>Wiederherstellungscode</strong> gut auf – damit
                kommst du auf jedem Gerät wieder in dein Profil. Alle Codes sind standardmäßig
                maskiert und lassen sich per <strong>Auge-Icon</strong> ein- oder ausblenden. Falls
                du deinen Code vergisst, melde dich beim Admin.
              </p>
            )}
          </section>

          {/* Tägliche Quiz-Challenge */}
          <section className="rounded-xl border border-amber-300/70 bg-amber-50/70 p-3.5 dark:border-amber-500/40 dark:bg-amber-950/35">
            <button
              type="button"
              onClick={() => toggleSection('daily')}
              aria-expanded={Boolean(openSections.daily)}
              className="flex w-full items-center justify-between gap-2 text-left"
            >
              <span className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-amber-900 dark:text-amber-200">
                <CalendarCheck2 className="h-4 w-4 text-amber-600 dark:text-amber-300" />
                <span>Tägliche Quiz-Challenge</span>
              </span>
              {openSections.daily ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-amber-700 dark:text-amber-300" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-amber-700 dark:text-amber-300" />
              )}
            </button>
            {openSections.daily && (
              <ul className="mt-2 list-disc space-y-1 pl-4 text-amber-900/90 dark:text-amber-100/90">
                <li>
                  1× täglich (ab 00:00 Uhr) <strong>5 identische Fragen</strong> für alle aus allen
                  Standardthemen (<strong>1.5× Punkte</strong> + Speed-Bonus).
                </li>
                <li>
                  <strong>3 Tage in Folge:</strong> bringt automatisch{' '}
                  <strong>+200 Bonuspunkte</strong>! Danach startet die Serie wieder bei Tag 1
                  (ebenso bei einem ausgelassenen Tag).
                </li>
              </ul>
            )}
          </section>

          {/* Solo & Streak */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <button
              type="button"
              onClick={() => toggleSection('solo')}
              aria-expanded={Boolean(openSections.solo)}
              className="flex w-full items-center justify-between gap-2 text-left"
            >
              <span className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
                <Zap className="h-4 w-4 text-brand" />
                <span>Solo-Modus</span>
              </span>
              {openSections.solo ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
              )}
            </button>
            {openSections.solo && (
              <div className="mt-2">
                <ul className="list-disc space-y-1 pl-4">
                  <li>
                    <strong>{APP_CONFIG.soloQuestionCount} Fragen</strong> sofort ohne Wartezeit –
                    mit frei wählbarer Schwierigkeit und Kategorie.
                  </li>
                  <li>
                    Multiplikatoren: Einzelthema <strong>1.0×</strong>, Mix aus{' '}
                    <strong>{APP_CONFIG.mixed8TopicCount}</strong> (<strong>1.2×</strong>), Alle
                    Standardthemen (<strong>1.5×</strong>).
                  </li>
                </ul>
                <div className="mt-2.5 flex items-start gap-2 rounded-lg border border-amber-300/70 bg-amber-50 px-3 py-2 text-xs text-amber-900 dark:border-amber-500/40 dark:bg-amber-950/45 dark:text-amber-200">
                  <Flame className="mt-0.5 h-4 w-4 shrink-0 text-amber-600 dark:text-amber-300" />
                  <span>
                    <strong>Streak-Modus:</strong> Bei{' '}
                    <em>Gemischte Schwierigkeit + Alle Standardthemen</em> (Solo) sowie bei{' '}
                    <em>Rundreise + Gemischte Schwierigkeit</em> (Duelle &amp; offene
                    Herausforderungen) geben 5 Richtige in Folge (rundenübergreifend){' '}
                    <strong>+25 % Extrapunkte</strong> auf die 5er-Serie!
                  </span>
                </div>
                <div className="mt-2 flex items-start gap-2 rounded-lg border border-amber-400/70 bg-amber-50/80 px-3 py-2 text-xs text-amber-900 dark:border-amber-500/45 dark:bg-amber-950/50 dark:text-amber-200">
                  <Sparkles className="mt-0.5 h-4 w-4 shrink-0 text-amber-500" />
                  <span>
                    <strong>Tägliche Bonus-Frage:</strong> Im <strong>ersten Solo des Tages</strong>{' '}
                    wird genau 1 zufällige Frage (Zufallsthema &amp; -schwierigkeit) zur{' '}
                    <strong>Bonus-Frage</strong> und bringt bei richtiger Antwort{' '}
                    <strong>+60 Extra-Punkte</strong>. Sie ist gold-bernsteinfarben umrahmt und
                    wird direkt beim Anzeigen gezählt. Achtung: Mit dem{' '}
                    <strong>Tauschjoker</strong> verfallen die +60 Extra-Punkte!
                  </span>
                </div>
              </div>
            )}
          </section>

          {/* Duell */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <button
              type="button"
              onClick={() => toggleSection('duel')}
              aria-expanded={Boolean(openSections.duel)}
              className="flex w-full items-center justify-between gap-2 text-left"
            >
              <span className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
                <Swords className="h-4 w-4 text-brand" />
                <span>Duell (1:1)</span>
              </span>
              {openSections.duel ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
              )}
            </button>
            {openSections.duel && (
              <div className="mt-2">
                <ul className="list-disc space-y-1 pl-4">
                  <li>
                    <strong>Individuell:</strong> 3 Runden à 5 Fragen (Themen wählbar)
                  </li>
                  <li>
                    <strong>Rundreise:</strong> 3 Runden à 5 Fragen (alle Standardthemen gemischt,{' '}
                    <strong>1.5×</strong>, bei gem. Schwierigkeit mit <strong>Streak-Bonus</strong>)
                  </li>
                  <li>
                    <strong>Blitz-Duell:</strong> 1 Runde à 8 Fragen (1 Thema)
                  </li>
                </ul>
                <p className="mt-2">
                  Das Duell startet erst nach Annahme (vorher kannst du es zurückziehen). Beide
                  spielen <strong>unabhängig voneinander</strong>. Ein 🟢 grüner Punkt zeigt, wer
                  gerade online ist. Nach <strong>48 Std.</strong> Inaktivität kannst du den
                  Abschluss ankündigen (dann hat dein Gegner noch <strong>24 Std.</strong>). Bei{' '}
                  <strong>Aufgabe oder langer Inaktivität</strong> gehen die im Duell erspielten
                  Punkte verloren. Der Sieger erhält{' '}
                  <strong>+{APP_CONFIG.duelWinnerBonus} Bonus-Punkte</strong>. Nach Abschluss kannst
                  du direkt eine <strong>Revanche</strong> im selben Modus &amp; Schwierigkeitsgrad
                  starten.
                </p>
                <p className="mt-2 flex items-start gap-2 rounded-lg border border-brand/25 bg-brand-soft/40 px-3 py-2 text-xs text-ink">
                  <Users className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand-dark" />
                  <span>
                    <strong>Herausforderungen an alle:</strong> Über{' '}
                    <strong>„Alle herausfordern“</strong> auf der Startseite erstellst du ein
                    offenes Duell mit vorausgewähltem Modus, Schwierigkeit und Thema. Du kannst{' '}
                    <strong>sofort starten oder später unter Duelle loslegen</strong> – der Erste,
                    der annimmt, spielt gegen dich (max. <strong>2 offene Herausforderungen</strong>{' '}
                    gleichzeitig, <strong>24 Std.</strong> gültig, jederzeit zurückziehbar).
                  </span>
                </p>
              </div>
            )}
          </section>

          {/* Punkte, Timer & Review */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <button
              type="button"
              onClick={() => toggleSection('scoring')}
              aria-expanded={Boolean(openSections.scoring)}
              className="flex w-full items-center justify-between gap-2 text-left"
            >
              <span className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
                <Timer className="h-4 w-4 text-brand" />
                <span>Punkte, Timer &amp; Fragen-Review</span>
              </span>
              {openSections.scoring ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
              )}
            </button>
            {openSections.scoring && (
              <div className="mt-2">
                <ul className="list-disc space-y-1 pl-4">
                  <li>
                    <strong>{APP_CONFIG.questionTimeLimitSec} Sekunden</strong> Zeit pro Frage
                    (serverseitig gemessen).
                  </li>
                  <li>
                    Basispunkte: Leicht <strong>10</strong>, Mittel <strong>20</strong>, Schwer{' '}
                    <strong>30</strong>.
                  </li>
                  <li>
                    <strong>Speed-Bonus:</strong> Antwort in unter{' '}
                    {APP_CONFIG.speedBonusThresholdSec} Sek. bringt bis zu{' '}
                    <strong>+{APP_CONFIG.maxSpeedBonus} Punkte</strong>.
                  </li>
                </ul>
                <p className="mt-2 flex items-start gap-2">
                  <BookOpen className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand" />
                  <span>
                    Direkt nach jeder Solo-Runde und Täglichen Challenge kannst du das{' '}
                    <strong>Fragen-Review</strong> aufklappen (Frage, eigene Antwort, Lösung &amp;
                    Erklärung) und <strong>als PDF speichern</strong>. Beim <strong>Duell</strong>{' '}
                    stehen das Fragen-Review und der PDF-Download erst{' '}
                    <strong>nach Abschluss</strong> des gesamten Duells bereit (und können für
                    abgeschlossene Duelle auch später jederzeit heruntergeladen werden). Die PDF wird
                    lokal im Browser erzeugt (keine Speicherung auf dem Server).
                  </span>
                </p>
              </div>
            )}
          </section>

          {/* Belohnungen & Joker */}
          <section className="rounded-xl border border-teal-200 bg-teal-50/70 p-3.5 dark:border-teal-500/40 dark:bg-teal-950/35">
            <button
              type="button"
              onClick={() => toggleSection('rewards')}
              aria-expanded={Boolean(openSections.rewards)}
              className="flex w-full items-center justify-between gap-2 text-left"
            >
              <span className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-teal-900 dark:text-teal-200">
                <Trophy className="h-4 w-4 text-brand" />
                <span>Sieger, Belohnungen &amp; Joker</span>
              </span>
              {openSections.rewards ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-teal-700 dark:text-teal-300" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-teal-700 dark:text-teal-300" />
              )}
            </button>
            {openSections.rewards && (
              <div className="mt-2.5 space-y-2.5">
                <p className="text-[11.5px] leading-relaxed text-teal-950/85 dark:text-teal-100/85">
                  Joker können in <strong>Solo, Duell &amp; Tageschallenge</strong> eingesetzt
                  werden – immer <strong>bevor eine Antwort gewählt wird</strong> und solange die
                  Zeit läuft. Pro Quiz ist regulär <strong>1 Joker</strong> einsetzbar (Ausnahme:
                  der <strong>Jahresjoker</strong>). Bei Gleichstand erhalten alle Erstplatzierten
                  die Auszeichnung.
                </p>
                <ul className="space-y-1.5">
                  <li className="flex items-start gap-2">
                    <Timer className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand" />
                    <span>
                      <strong>Zeitjoker (Tagessieg, max. {APP_CONFIG.maxTimeJokers}):</strong>{' '}
                      +{APP_CONFIG.timeJokerBonusSec} Sek. zusätzliche Bedenkzeit für die aktuelle
                      Frage (Speed-Bonus bleibt erhalten).
                    </span>
                  </li>
                  <li className="flex items-start gap-2">
                    <RefreshCw className="mt-0.5 h-3.5 w-3.5 shrink-0 text-sky-600 dark:text-sky-400" />
                    <span>
                      <strong>Tauschjoker (Wochensieg, max. {APP_CONFIG.maxSwapJokers}):</strong>{' '}
                      Tauscht die aktuelle Frage gegen eine neue zufällige Frage aus den{' '}
                      <strong>Standardthemen</strong> bei gleichem Schwierigkeitsgrad.
                    </span>
                  </li>
                  <li className="flex items-start gap-2">
                    <Sparkles className="mt-0.5 h-3.5 w-3.5 shrink-0 text-purple-600 dark:text-purple-400" />
                    <span>
                      <strong>Doppelnjoker (Monatssieg, max. {APP_CONFIG.maxDoubleJokers}):</strong>{' '}
                      Verdoppelt bei richtiger Antwort nur die regulären Basispunkte – Extra-Punkte
                      (Multiplikator &amp; Speed-Bonus) kommen danach obendrauf.
                    </span>
                  </li>
                  <li className="flex items-start gap-2">
                    <Ban className="mt-0.5 h-3.5 w-3.5 shrink-0 text-amber-600 dark:text-amber-400" />
                    <span>
                      <strong>
                        Ausschlussjoker / Jahresjoker (Jahressieg, max.{' '}
                        {APP_CONFIG.maxEliminateJokers}):
                      </strong>{' '}
                      Blendet eine falsche Antwort aus (wird inaktiv). Der amtierende
                      Jahressieger erhält ihn ein Kalenderjahr lang{' '}
                      <strong>1× pro Woche neu</strong> (Reset jeden Montag 00:00 Uhr, nicht
                      ansparbar). Als einziger Joker darf er <strong>zusätzlich</strong> zu einem
                      anderen Joker im selben Quiz und sogar bei derselben Frage genutzt werden.
                    </span>
                  </li>
                </ul>
                <p className="rounded-lg border border-amber-200/80 bg-amber-50/70 px-2.5 py-1.5 text-[11px] leading-snug text-amber-900 dark:border-amber-500/35 dark:bg-amber-950/40 dark:text-amber-100">
                  <strong>Hinweis zum Kombinieren:</strong> Möchtest du erst die Frage tauschen und
                  dann eine Antwort ausschließen, setze <strong>zuerst den Tauschjoker</strong> ein.
                  Sobald der Ausschlussjoker aktiv ist, wird der Tauschjoker für diese Frage
                  ausgegraut.
                </p>
                <div className="rounded-lg border border-teal-200/80 bg-white/75 px-3 py-2.5 text-[11.5px] leading-snug text-ink dark:border-teal-500/30 dark:bg-slate-900/50">
                  <div className="font-bold text-teal-900 dark:text-teal-200">
                    Wanderpokal-Badges (neben dem Namen)
                  </div>
                  <p className="mt-1 text-ink-muted">
                    Aktuelle Sieger tragen ein Badge überall neben ihrem Namen (Startseite,
                    Highscore, Duelle, Highlights, Profil usw.). Jeder Titel wandert automatisch
                    nach Ablauf der Phase. Bei mehreren Titeln wird{' '}
                    <strong>nur die höchste Auszeichnung</strong> angezeigt:
                  </p>
                  <ul className="mt-2 space-y-1 text-ink-muted">
                    <li className="flex items-center gap-2">
                      <ChampionCrown badgeKind="yearly" />
                      <span>
                        <strong className="text-ink">Jahreschampion</strong> – wechselt am 1.
                        Januar
                      </span>
                    </li>
                    <li className="flex items-center gap-2">
                      <ChampionCrown badgeKind="monthly" />
                      <span>
                        <strong className="text-ink">Monatssieger</strong> – wechselt am 1. des
                        Monats
                      </span>
                    </li>
                    <li className="flex items-center gap-2">
                      <ChampionCrown badgeKind="weekly" />
                      <span>
                        <strong className="text-ink">Wochensieger</strong> – wechselt montags
                        00:00 Uhr
                      </span>
                    </li>
                    <li className="flex items-center gap-2">
                      <ChampionCrown badgeKind="daily" />
                      <span>
                        <strong className="text-ink">Tagessieger</strong> – wechselt täglich
                        00:00 Uhr
                      </span>
                    </li>
                  </ul>
                </div>
                <p className="text-[11px] text-teal-900/75 dark:text-teal-100/75">
                  Deinen Vorrat findest du im <strong>Spielerprofil</strong> unter{' '}
                  <strong>„Deine Joker“</strong>.
                </p>
              </div>
            )}
          </section>

          {/* Extras */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <button
              type="button"
              onClick={() => toggleSection('extras')}
              aria-expanded={Boolean(openSections.extras)}
              className="flex w-full items-center justify-between gap-2 text-left"
            >
              <span className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
                <Trophy className="h-4 w-4 text-brand" />
                <span>Statistik, Highscore, Herzen &amp; Extras</span>
              </span>
              {openSections.extras ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
              )}
            </button>
            {openSections.extras && (
              <ul className="mt-2 space-y-1.5">
                <li className="flex items-start gap-2">
                  <BarChart3 className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand" />
                  <span>
                    Im <strong>Profil</strong> unter <strong>„DEINE STATISTIK“</strong>{' '}
                    (aufklappbar): Mixed-Streak, Bonus-Frage, Duell-Bilanz, Schwierigkeiten, Antwortzeiten,
                    Stärken &amp; Schwächen sowie deine Tägliche Challenge.
                  </span>
                </li>
                <li className="flex items-start gap-2">
                  <Activity className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand" />
                  <span>
                    <strong>Mini-Aktivitätsfeed („Gerade in der Runde“):</strong> Aufklappbar auf
                    der Startseite (letzte <strong>10 Aktivitäten</strong> der Gruppe). Im{' '}
                    <strong>Spielerprofil</strong> kannst du für jede Aktivitätsart einzeln an- oder
                    abschalten, ob sie dort angezeigt wird.
                  </span>
                </li>
                <li className="flex items-start gap-2">
                  <Vote className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand" />
                  <span>
                    <strong>Umfragen:</strong> Aufklappbar auf der Startseite findest du
                    gelegentlich Umfragen der Runde (mit <strong>Einfach- oder Mehrfachauswahl</strong>).
                    Solange eine Umfrage offen ist, kannst du deine Stimme jederzeit ändern oder
                    zurücknehmen.
                  </span>
                </li>
                <li className="flex items-start gap-2">
                  <Trophy className="mt-0.5 h-3.5 w-3.5 shrink-0 text-amber-500" />
                  <span>
                    Ranglisten für <strong>Tag, Woche, Monat, Jahr</strong> und{' '}
                    <strong>Gesamt</strong>.
                  </span>
                </li>
                <li className="flex items-start gap-2">
                  <Heart className="mt-0.5 h-3.5 w-3.5 shrink-0 text-rose-500" />
                  <span>
                    Sende anderen Spielern als Anerkennung ein <strong>Herz</strong> mit Nachricht.
                    Deine erhaltenen Herzen findest du aufklappbar im Profil.
                  </span>
                </li>
                <li className="flex items-start gap-2">
                  <Bot className="mt-0.5 h-3.5 w-3.5 shrink-0 text-indigo-500" />
                  <span>
                    <strong>Qu·Ci (Bot):</strong> Kannst du jederzeit &amp; unbegrenzt zum Duell
                    herausfordern (auch wenn pausiert) – startet sofort und spielt locker-ausgewogen
                    mit. Von sich aus fordert Qu·Ci <strong>max. 1× täglich pro Spieler</strong>{' '}
                    heraus (im Pause-Modus gar nicht) und schickt gelegentlich ein Herz (
                    <strong>max. 1× pro Woche</strong>). Laufende Duelle können immer regulär
                    beendet werden. Nach <strong>72 Std.</strong> werden unbeantwortete Einladungen
                    gelöscht und inaktive Duelle gegen Qu·Ci <strong>ohne Punktverlust</strong>{' '}
                    abgebrochen (erspielte Punkte bleiben erhalten). Nicht in Rangliste oder
                    Zeitjoker-Wertung enthalten.
                  </span>
                </li>
                <li className="flex items-start gap-2">
                  <Share2 className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand" />
                  <span>
                    Im <strong>Profil</strong> findest du deinen Einladungslink (WhatsApp/E-Mail)
                    sowie <em>Account löschen</em>.
                  </span>
                </li>
                <li className="flex items-start gap-2">
                  <Moon className="mt-0.5 h-3.5 w-3.5 shrink-0 text-ink-subtle" />
                  <span>
                    Oben rechts wechselst du per <strong>Sonne/Mond-Icon</strong> zwischen Hell- und
                    Dunkelmodus.
                  </span>
                </li>
              </ul>
            )}
          </section>
        </div>

        <button type="button" onClick={onClose} className="btn-primary mt-5 w-full">
          Alles klar!
        </button>
      </div>
    </div>
  );
};
