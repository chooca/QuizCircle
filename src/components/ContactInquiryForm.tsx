import React, { useState } from 'react';
import { Send, CheckCircle2, Mail, ChevronDown, ChevronUp } from 'lucide-react';
import { api } from '../lib/api';

interface ContactInquiryFormProps {
  /** Wenn true, ist das Formular direkt geöffnet (z. B. in Datenschutz & Hinweis). */
  defaultOpen?: boolean;
  /** Eindeutiges Präfix für HTML-IDs, falls mehrere Formulare gleichzeitig im DOM sind. */
  idPrefix?: string;
  /** Optionale Überschrift. */
  title?: string;
  /** Optionaler Beschreibungstext. */
  description?: string;
  /** Optionale CSS-Klasse für den äußeren Container. */
  className?: string;
  /** Kompakter Stil ohne eigenen Rahmen (z. B. innerhalb einer bestehenden Box). */
  embedded?: boolean;
}

export const ContactInquiryForm: React.FC<ContactInquiryFormProps> = ({
  defaultOpen = true,
  idPrefix = 'contact',
  title = 'Kontaktformular',
  description = 'Zum Schutz vor Spam-Bots wird keine E-Mail-Adresse im Quelltext ausgeliefert. Sende deine Nachricht hier direkt und rate-limitiert an den Betreiber.',
  className = '',
  embedded = false,
}) => {
  const [open, setOpen] = useState(defaultOpen);
  const [name, setName] = useState('');
  const [replyContact, setReplyContact] = useState('');
  const [message, setMessage] = useState('');
  const [website, setWebsite] = useState(''); // Unsichtbares Honeypot-Feld gegen Formular-Bots
  const [sending, setSending] = useState(false);
  const [sent, setSent] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const trimmedLen = message.trim().length;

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

  const limitsBlock = (
    <p className="text-[11px] leading-relaxed text-ink-subtle">
      <strong>Limitierungen:</strong> Max. 3 Anfragen pro 60 Minuten (pro IP-Hash) · Nachricht
      10–900 Zeichen · Name (max. 60) &amp; Antwort-E-Mail (max. 120) optional.
    </p>
  );

  const formContent = sent ? (
    <div className="space-y-2">
      <div className="flex items-center gap-2 rounded-lg border border-emerald-200 bg-correct-soft px-3 py-2.5 text-xs font-semibold text-correct">
        <CheckCircle2 className="h-4 w-4 shrink-0" />
        <span>Deine Anfrage wurde sicher übermittelt. Vielen Dank!</span>
      </div>
      <button
        type="button"
        onClick={() => {
          setSent(false);
          setError(null);
        }}
        className="text-xs font-semibold text-brand-dark hover:underline"
      >
        Weitere Nachricht schreiben
      </button>
    </div>
  ) : (
    <form onSubmit={(e) => void handleSubmitInquiry(e)} className="space-y-2.5">
      {/* Unsichtbares Honeypot-Feld gegen Bots */}
      <div className="hidden" aria-hidden="true">
        <label htmlFor={`${idPrefix}-website`}>Website</label>
        <input
          id={`${idPrefix}-website`}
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

      <div>
        <textarea
          rows={3}
          required
          minLength={10}
          maxLength={900}
          value={message}
          onChange={(e) => setMessage(e.target.value)}
          placeholder="Deine Nachricht, Frage oder dein Anliegen …"
          className="input-field resize-none py-2 text-xs"
        />
        <div className="mt-1 flex justify-end text-[11px] tabular-nums text-ink-subtle">
          {trimmedLen} / 900 Zeichen (mind. 10)
        </div>
      </div>

      {error && (
        <div className="rounded-lg border border-red-200 bg-wrong-soft px-3 py-2 text-xs text-wrong">
          {error}
        </div>
      )}

      <button type="submit" disabled={sending} className="btn-primary w-full py-2 text-xs">
        <Send className="h-3.5 w-3.5" />
        <span>{sending ? 'Sende…' : 'Anfrage absenden'}</span>
      </button>
    </form>
  );

  if (embedded) {
    return (
      <div className={`space-y-2.5 ${className}`}>
        <p className="text-xs">{description}</p>
        {limitsBlock}
        {formContent}
      </div>
    );
  }

  return (
    <section
      className={`rounded-xl border border-slate-200 bg-slate-50 p-3.5 dark:border-slate-700/70 dark:bg-slate-900/40 ${className}`}
    >
      <button
        type="button"
        onClick={() => setOpen((prev) => !prev)}
        className="flex w-full items-start justify-between gap-2 text-left"
        aria-expanded={open}
        aria-controls={`${idPrefix}-form-body`}
      >
        <div className="flex items-start gap-2.5">
          <div className="mt-0.5 flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-brand-soft text-brand-dark">
            <Mail className="h-3.5 w-3.5" />
          </div>
          <div>
            <h3 className="text-xs font-bold uppercase tracking-wide text-ink">{title}</h3>
            <p className="mt-0.5 text-[11px] text-ink-subtle">
              Max. 3 Anfragen / 60 Min. · 10–900 Zeichen · Spam-geschützt
            </p>
          </div>
        </div>
        {open ? (
          <ChevronUp className="mt-1 h-4 w-4 shrink-0 text-ink-subtle" />
        ) : (
          <ChevronDown className="mt-1 h-4 w-4 shrink-0 text-ink-subtle" />
        )}
      </button>

      {open && (
        <div id={`${idPrefix}-form-body`} className="mt-3 space-y-2.5 border-t border-slate-200/80 pt-3 dark:border-slate-700/70">
          <p className="text-xs text-ink-muted">{description}</p>
          {limitsBlock}
          {formContent}
        </div>
      )}
    </section>
  );
};
