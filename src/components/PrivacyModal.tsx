import React, { useState } from 'react';
import { ShieldCheck, X, Copy, Check, Eye, Lock } from 'lucide-react';
import { APP_CONFIG } from '../config';

interface PrivacyModalProps {
  onClose: () => void;
}

// Spam- und Scraper-Schutz: Die Kontakt-Adresse liegt nicht im Klartext im Code oder als mailto:-Link vor,
// sondern wird erst nach einem aktiven Klick des Nutzers zusammengesetzt.
const CONTACT_CODES = [99, 104, 111, 111, 99, 97, 46, 103, 116, 64, 112, 114, 111, 116, 111, 110, 46, 109, 101];

function decodeContactEmail(): string {
  return String.fromCharCode(...CONTACT_CODES);
}

export const PrivacyModal: React.FC<PrivacyModalProps> = ({ onClose }) => {
  const [revealedEmail, setRevealedEmail] = useState<string | null>(null);
  const [copied, setCopied] = useState(false);

  const handleReveal = () => {
    setRevealedEmail(decodeContactEmail());
  };

  const handleCopy = async () => {
    const email = revealedEmail ?? decodeContactEmail();
    try {
      await navigator.clipboard.writeText(email);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Fallback ignored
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
                Datenschutzerklärung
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
            aria-label="Datenschutzerklärung schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="mt-5 space-y-3.5 text-xs leading-relaxed text-ink-muted sm:text-sm">
          {/* 1. Verantwortlicher */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              1. Verantwortlicher &amp; Kontakt
            </h3>
            <p className="mb-2">
              Verantwortlich für diese private Quiz-Webapp ({APP_CONFIG.appName}) ist der Betreiber.
              Zum Schutz vor Spam-Bots wird die Kontaktadresse erst auf Klick angezeigt:
            </p>
            {revealedEmail ? (
              <div className="flex flex-wrap items-center gap-2">
                <span className="select-all rounded-lg border border-borderline bg-white px-2.5 py-1.5 font-mono text-xs font-semibold text-ink">
                  {revealedEmail}
                </span>
                <button
                  type="button"
                  onClick={() => void handleCopy()}
                  className="btn-secondary px-2.5 py-1.5 text-xs"
                >
                  {copied ? (
                    <>
                      <Check className="h-3.5 w-3.5 text-correct" />
                      <span>Kopiert</span>
                    </>
                  ) : (
                    <>
                      <Copy className="h-3.5 w-3.5" />
                      <span>Kopieren</span>
                    </>
                  )}
                </button>
              </div>
            ) : (
              <button
                type="button"
                onClick={handleReveal}
                className="btn-secondary px-3 py-1.5 text-xs"
              >
                <Eye className="h-3.5 w-3.5" />
                <span>E-Mail-Adresse anzeigen</span>
              </button>
            )}
          </section>

          {/* 2. Cookies, Tracking & localStorage */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 flex items-center gap-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              <Lock className="h-3.5 w-3.5 text-brand" />
              <span>2. Cookies, Tracking &amp; lokale Speicherung</span>
            </h3>
            <p>
              Diese Seite setzt <strong>keine Cookies</strong> und verwendet{' '}
              <strong>keine Analyse- oder Tracking-Dienste</strong> (kein Google Analytics, kein
              Werbepixel). Deshalb ist kein Consent-Banner erforderlich (§ 25 Abs. 2 Nr. 2 TDDDG).
            </p>
            <p className="mt-2">
              Ausschließlich technisch notwendig speichert dein Browser im <code>localStorage</code>:
            </p>
            <ul className="mt-1 list-disc space-y-0.5 pl-4">
              <li>
                <strong>Spielerprofil &amp; Wiederherstellungscode</strong> (für deinen Login)
              </li>
              <li>
                <strong>Status des Gruppen-Zugangscodes</strong>
              </li>
              <li>
                <strong>Optionale Einladungs-ID</strong> (nur bis zur Registrierung)
              </li>
              <li>
                <strong>Design-Einstellung</strong> (Hell- / Dunkelmodus)
              </li>
            </ul>
          </section>

          {/* 3. Hosting & Datenbank */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              3. Hosting, Datenbank &amp; verarbeitete Daten
            </h3>
            <ul className="list-disc space-y-1 pl-4">
              <li>
                <strong>GitHub Pages (GitHub Inc., USA):</strong> Beim Aufruf der Webseite werden
                technisch bedingt Server-Logfiles (z. B. IP-Adresse, Zeitpunkt, Browser) verarbeitet
                (Art. 6 Abs. 1 lit. f DSGVO).
              </li>
              <li>
                <strong>Supabase (Region EU – Frankfurt am Main):</strong> Zur Bereitstellung des
                Spiels speichern wir deinen Spielernamen, den gehashten Wiederherstellungscode,
                Spielstände, Punkte, Duelle, Zeitjoker, Herzen/Kurznachrichten, Feedback sowie –
                nur falls du sie freiwillig angibst – deine E-Mail-Adresse samt Update-Einwilligung
                (Art. 6 Abs. 1 lit. b bzw. a DSGVO).
              </li>
              <li>
                <strong>Missbrauchs- &amp; Brute-Force-Schutz:</strong> Für das Rate-Limiting beim
                Login wird die IP-Adresse ausschließlich als <strong>SHA-256-Hash</strong>{' '}
                (nicht im Klartext) verarbeitet (Art. 6 Abs. 1 lit. f DSGVO).
              </li>
            </ul>
          </section>

          {/* 4. Schriftarten, PDF & externe Links */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              4. Schriftarten, PDF-Export &amp; Teilen-Links
            </h3>
            <ul className="list-disc space-y-1 pl-4">
              <li>
                <strong>Lokale Schriftarten:</strong> Die Schriftart <em>Inter</em> ist vollständig
                lokal eingebunden – es erfolgt <strong>keine</strong> Verbindung zu Google Fonts.
              </li>
              <li>
                <strong>PDF-Export:</strong> Fragen-Reviews werden zu <strong>100 % lokal in
                deinem Browser</strong> erstellt und nicht auf einem Server gespeichert.
              </li>
              <li>
                <strong>WhatsApp-Links (wa.me):</strong> Daten werden erst übertragen, wenn du aktiv
                auf einen Teilen-Link klickst.
              </li>
            </ul>
          </section>

          {/* 5. Speicherdauer & Rechte */}
          <section className="rounded-xl border border-slate-200 bg-slate-50 p-3.5">
            <h3 className="mb-1.5 text-xs font-bold uppercase tracking-wide text-ink">
              5. Löschung &amp; deine Rechte
            </h3>
            <p>
              Du kannst dein Profil samt Punkten, Verlauf und optionaler E-Mail jederzeit selbst
              über <strong>„Account löschen“</strong> im Spielerprofil entfernen. Zudem stehen dir
              nach der DSGVO die Rechte auf <strong>Auskunft, Berichtigung, Löschung, Einschränkung
              der Verarbeitung, Widerspruch</strong> sowie das Recht auf{' '}
              <strong>Beschwerde bei einer Datenschutz-Aufsichtsbehörde</strong> zu.
            </p>
          </section>
        </div>

        <button type="button" onClick={onClose} className="btn-primary mt-5 w-full">
          Schließen
        </button>
      </div>
    </div>
  );
};
