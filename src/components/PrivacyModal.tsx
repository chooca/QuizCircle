import React, { useState } from 'react';
import { ShieldCheck, X, Send, CheckCircle2, Lock } from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';

interface PrivacyModalProps {
  onClose: () => void;
}

const DATA_CATEGORIES: {
  name: string;
  purpose: string;
  basis: string;
  retention: string;
}[] = [
  {
    name: 'Server-Logfiles (GitHub Pages: IP-Adresse, Zeitpunkt, Browser/User-Agent)',
    purpose: 'Auslieferung, technischer Betrieb und IT-Sicherheit',
    basis: 'Art. 6 Abs. 1 lit. f DSGVO (berechtigtes Interesse)',
    retention: 'Temporär gemäß GitHub-Vorgaben (in der Regel wenige Tage)',
  },
  {
    name: 'Spielerprofil & Spielstand (Name, gehashter Wiederherstellungscode, Punkte, Duelle, Zeitjoker, Herzen/Kurznachrichten)',
    purpose: 'Bereitstellung und Synchronisierung des Spiels',
    basis: 'Art. 6 Abs. 1 lit. b DSGVO (Nutzungsverhältnis)',
    retention:
      'Bis zur Löschung über „Account löschen“ im Spielerprofil (abgeschlossene Duelle bleiben anonymisiert als „Spieler ausgetreten“ erhalten)',
  },
  {
    name: 'Optionale E-Mail-Adresse & Update-Einwilligung',
    purpose: 'Freiwillige Information über neue Fragen und Funktionen',
    basis: 'Art. 6 Abs. 1 lit. a DSGVO (Einwilligung, jederzeit widerrufbar)',
    retention: 'Bis zum Löschen der E-Mail im Profil, Widerruf oder Account-Löschung',
  },
  {
    name: 'SHA-256-IP-Hash (pseudonymisiert, nicht anonym)',
    purpose: 'Rate-Limiting / Schutz vor Brute-Force- und Spam-Anfragen',
    basis: 'Art. 6 Abs. 1 lit. f DSGVO (Missbrauchsschutz). Hinweis: Ein Hash ist ein pseudonymisiertes personenbezogenes Datum, keine anonyme Information.',
    retention: '60-Minuten-Zeitfenster bzw. aktive Sperrdauer; automatische Löschung in rate_limits spätestens 24 Stunden nach letzter Aktivität ohne aktive Sperre',
  },
  {
    name: 'Lokale Speicherung (localStorage: Profil/Code, Gruppencode-Status, Einladungs-ID, Design)',
    purpose: 'Technisch notwendige App-Funktion ohne Cookies & Tracking',
    basis: '§ 25 Abs. 2 Nr. 2 TDDDG i. V. m. Art. 6 Abs. 1 lit. b / f DSGVO',
    retention: 'Ausschließlich lokal im Browser bis zum Abmelden oder Löschen der Browserdaten',
  },
  {
    name: 'Datenschutz- & Kontaktanfragen',
    purpose: 'Bearbeitung deiner Auskunfts-, Lösch- oder sonstigen Datenschutzanfrage',
    basis: 'Art. 6 Abs. 1 lit. f DSGVO (bzw. Art. 6 Abs. 1 lit. c DSGVO bei gesetzlichen Pflichten)',
    retention: 'Automatische Löschung 30 Tage nach Abschluss der Bearbeitung (status „erledigt“), sofern keine gesetzlichen Aufbewahrungspflichten entgegenstehen',
  },
  {
    name: 'Reguläres Feedback & Fragewünsche',
    purpose: 'Verbesserung der App und Pflege des Fragenbestands',
    basis: 'Art. 6 Abs. 1 lit. f DSGVO (berechtigtes Interesse an der Weiterentwicklung)',
    retention: 'Bis zur Umsetzung/Erledigung oder Löschung durch den Admin bzw. Account-Löschung',
  },
  {
    name: 'PDF-Export & WhatsApp-Teilen',
    purpose: 'Lokaler Review-Export & freiwilliges Teilen',
    basis: 'Art. 6 Abs. 1 lit. a / b DSGVO',
    retention: 'Keine Speicherung auf unseren Servern (PDF 100 % lokal; WhatsApp nur bei aktivem Klick)',
  },
];

export const PrivacyModal: React.FC<PrivacyModalProps> = ({ onClose }) => {
  const [name, setName] = useState('');
  const [replyContact, setReplyContact] = useState('');
  const [message, setMessage] = useState('');
  const [website, setWebsite] = useState(''); // Unsichtbares Honeypot-Feld gegen Formular-Bots
  const [sending, setSending] = useState(false);
  const [sent, setSent] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const handleSubmitInquiry = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    const trimmed = message.trim();
    if (trimmed.length < 10) {
      setError('Bitte schreibe mindestens 10 Zeichen.');
      return;
    }

    setSending(true);
    try {
      await api.submitPrivacyInquiry({
        name: name.trim(),
        reply_contact: replyContact.trim(),
        message: trimmed,
        website,
      });
      setSent(true);
      setName('');
      setReplyContact('');
      setMessage('');
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'Anfrage konnte nicht gesendet werden. Bitte versuche es später erneut.'
      );
    } finally {
      setSending(false);
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/50 p-4 backdrop-blur-sm"
      role="dialog"
      aria-modal="true"
      aria-labelledby="privacy-modal-title"
      onClick={(e) => {
        if (e.target === e.currentTarget) onClose();
      }}
    >
      <div className="max-h-[90vh] w-full max-w-lg overflow-y-auto rounded-2xl border border-borderline bg-white p-5 shadow-xl sm:p-6 animate-fade-in">
        {/* Header */}
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-brand-soft text-brand-dark">
              <ShieldCheck className="h-5 w-5" />
            </div>
            <div>
              <h2 id="privacy-modal-title" className="text-lg font-extrabold text-ink">
                Datenschutz &amp; Hinweis
              </h2>
              <p className="text-xs text-ink-muted">
                {APP_CONFIG.appName} – Stand: Dezember 2026
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1.5 text-ink-subtle transition-colors hover:bg-slate-100 hover:text-ink"
            aria-label="Datenschutz und Hinweis schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="mt-5 space-y-3.5 text-xs leading-relaxed text-ink-muted sm:text-sm">
          {/* Hinweis zum Betrieb */}
          <section className="rounded-xl border border-teal-200/80 bg-teal-50/60 p-3.5 dark:border-teal-500/35 dark:bg-teal-950/30">
            <h3 className="mb-1 text-xs font-bold uppercase tracking-wide text-teal-900 dark:text-teal-200">
              Hinweis zum Betrieb (Privatprojekt)
            </h3>
            <p className="text-teal-900/90 dark:text-teal-100/90">
              <strong>{APP_CONFIG.appName}</strong> ist ein rein privates, nicht-geschäftsmäßiges
              Projekt für Freunde und Familie ohne Gewinnerzielungsabsicht, Werbung oder
              kommerzielle Angebote. Es besteht daher keine Impressumspflicht gemäß § 5 DDG.
            </p>
          </section>

          {/* 1. Cookies, Tracking & Consent */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 flex items-center gap-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              <Lock className="h-3.5 w-3.5 text-brand" />
              <span>1. Cookies, Tracking &amp; lokale Schriftarten</span>
            </h3>
            <p>
              Diese Seite setzt <strong>keine Cookies</strong> und nutzt{' '}
              <strong>keine Analyse- oder Tracking-Dienste</strong> (kein Google Analytics, kein
              Werbepixel). Es ist daher kein Consent-Banner erforderlich (§ 25 Abs. 2 Nr. 2 TDDDG).
              Die Schriftart <em>Inter</em> ist vollständig lokal eingebunden – es erfolgt{' '}
              <strong>keine Verbindung zu Google Fonts</strong>.
            </p>
          </section>

          {/* 2. Datenarten, Rechtsgrundlagen & Speicherdauer */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-2 text-xs font-bold uppercase tracking-wide text-ink">
              2. Datenarten, Rechtsgrundlagen &amp; Speicherdauer
            </h3>
            <div className="space-y-2.5">
              {DATA_CATEGORIES.map((cat) => (
                <div
                  key={cat.name}
                  className="rounded-lg border border-slate-200/80 bg-white p-2.5 text-xs dark:border-slate-700 dark:bg-slate-900/50"
                >
                  <p className="font-bold text-ink">{cat.name}</p>
                  <p className="mt-1">
                    <strong>Zweck:</strong> {cat.purpose}
                  </p>
                  <p>
                    <strong>Rechtsgrundlage:</strong> {cat.basis}
                  </p>
                  <p>
                    <strong>Speicherdauer:</strong> {cat.retention}
                  </p>
                </div>
              ))}
            </div>
          </section>

          {/* 3. Hosting & Drittanbieter */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              3. Hosting &amp; Auftragsverarbeiter
            </h3>
            <ul className="list-disc space-y-1 pl-4">
              <li>
                <strong>GitHub Pages (GitHub Inc., USA):</strong> statisches Hosting der Webapp.
              </li>
              <li>
                <strong>Supabase (Region EU – Frankfurt am Main):</strong> Datenbank und
                serverseitige Spiellogik.
              </li>
            </ul>
          </section>

          {/* 4. Löschung & Rechte */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              4. Löschung &amp; deine Rechte
            </h3>
            <p>
              Du kannst dein Profil samt Punkten, Verlauf und optionaler E-Mail jederzeit selbst
              über <strong>„Account löschen“</strong> im Spielerprofil entfernen. Zudem stehen dir
              nach der DSGVO die Rechte auf <strong>Auskunft, Berichtigung, Löschung, Einschränkung
              der Verarbeitung, Widerspruch</strong> sowie das Recht auf{' '}
              <strong>Beschwerde bei einer Datenschutz-Aufsichtsbehörde</strong> zu.
            </p>
          </section>

          {/* 5. Verantwortlicher & geschütztes Kontaktformular */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              5. Kontakt &amp; Datenschutzanfragen
            </h3>
            <p className="mb-2.5 text-xs">
              Zum zuverlässigen Schutz vor Spam-Bots wird <strong>keine E-Mail-Adresse</strong> im
              Quelltext oder Browser ausgeliefert. Du kannst deine Anfrage hier direkt und
              rate-limitiert an den Betreiber senden:
            </p>

            {sent ? (
              <div className="flex items-center gap-2 rounded-lg border border-emerald-200 bg-correct-soft px-3 py-2.5 text-xs font-semibold text-correct">
                <CheckCircle2 className="h-4 w-4 shrink-0" />
                <span>Deine Anfrage wurde sicher übermittelt. Vielen Dank!</span>
              </div>
            ) : (
              <form onSubmit={(e) => void handleSubmitInquiry(e)} className="space-y-2.5">
                {/* Unsichtbares Honeypot-Feld gegen Bots */}
                <div className="hidden" aria-hidden="true">
                  <label htmlFor="privacy-website">Website</label>
                  <input
                    id="privacy-website"
                    type="text"
                    tabIndex={-1}
                    autoComplete="off"
                    value={website}
                    onChange={(e) => setWebsite(e.target.value)}
                  />
                </div>

                <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                  <input
                    type="text"
                    maxLength={60}
                    value={name}
                    onChange={(e) => setName(e.target.value)}
                    placeholder="Name (optional)"
                    className="input-field py-2 text-xs"
                  />
                  <input
                    type="text"
                    maxLength={120}
                    value={replyContact}
                    onChange={(e) => setReplyContact(e.target.value)}
                    placeholder="E-Mail für Antwort (optional)"
                    className="input-field py-2 text-xs"
                  />
                </div>
                <textarea
                  rows={3}
                  required
                  minLength={10}
                  maxLength={900}
                  value={message}
                  onChange={(e) => setMessage(e.target.value)}
                  placeholder="Deine Frage oder dein Anliegen zum Datenschutz …"
                  className="input-field resize-none py-2 text-xs"
                />

                {error && (
                  <div className="rounded-lg border border-red-200 bg-wrong-soft px-3 py-2 text-xs text-wrong">
                    {error}
                  </div>
                )}

                <button
                  type="submit"
                  disabled={sending}
                  className="btn-primary w-full py-2 text-xs"
                >
                  <Send className="h-3.5 w-3.5" />
                  <span>{sending ? 'Sende…' : 'Anfrage absenden'}</span>
                </button>
              </form>
            )}
          </section>
        </div>

        <button type="button" onClick={onClose} className="btn-secondary mt-5 w-full">
          Schließen
        </button>
      </div>
    </div>
  );
};
