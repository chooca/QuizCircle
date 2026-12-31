import React from 'react';
import { ShieldCheck, X, Lock } from 'lucide-react';
import { APP_CONFIG } from '../config';
import { ContactInquiryForm } from './ContactInquiryForm';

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
            <ContactInquiryForm
              embedded
              idPrefix="privacy"
              description="Zum zuverlässigen Schutz vor Spam-Bots wird keine E-Mail-Adresse im Quelltext oder Browser ausgeliefert. Du kannst deine Anfrage hier direkt und rate-limitiert an den Betreiber senden:"
            />
          </section>
        </div>

        <button type="button" onClick={onClose} className="btn-secondary mt-5 w-full">
          Schließen
        </button>
      </div>
    </div>
  );
};
