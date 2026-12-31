import React, { useEffect, useState } from 'react';
import {
  X,
  Send,
  Lightbulb,
  Wrench,
  Bug,
  HelpCircle,
  Mail,
  CheckCircle2,
  Clock,
  MessageSquarePlus,
} from 'lucide-react';
import { api } from '../lib/api';
import { formatGermanDate } from '../lib/scoring';
import type { FeedbackCategory, FeedbackItem, PlayerProfile } from '../types';

interface FeedbackModalProps {
  player: PlayerProfile;
  onClose: () => void;
}

type CombinedCategory = FeedbackCategory | 'contact';

const CATEGORIES: {
  id: CombinedCategory;
  label: string;
  icon: React.FC<{ className?: string }>;
}[] = [
  { id: 'wish', label: 'Wunsch', icon: Lightbulb },
  { id: 'improvement', label: 'Verbesserung', icon: Wrench },
  { id: 'bug', label: 'Fehler melden', icon: Bug },
  { id: 'question', label: 'Fragen-Idee', icon: HelpCircle },
  { id: 'contact', label: 'Kontakt / Datenschutz', icon: Mail },
];

const CATEGORY_LABEL: Record<FeedbackCategory, string> = {
  wish: 'Wunsch',
  improvement: 'Verbesserung',
  bug: 'Fehler',
  question: 'Fragen-Idee',
};

export const FeedbackModal: React.FC<FeedbackModalProps> = ({ player, onClose }) => {
  const [category, setCategory] = useState<CombinedCategory>('wish');
  const [message, setMessage] = useState('');
  const [contactName, setContactName] = useState(player.name);
  const [replyContact, setReplyContact] = useState(player.email ?? '');
  const [website, setWebsite] = useState(''); // Unsichtbares Honeypot-Feld gegen Bots
  const [submitting, setSubmitting] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);
  const [items, setItems] = useState<FeedbackItem[]>([]);
  const [loadingList, setLoadingList] = useState(true);

  const isContact = category === 'contact';
  const maxLength = isContact ? 900 : 1000;
  const minLength = isContact ? 10 : 3;

  useEffect(() => {
    let active = true;
    const load = async () => {
      try {
        const list = await api.getMyFeedback(player.id);
        if (active) setItems(list);
      } catch {
        // Silent fallback for history list
      } finally {
        if (active) setLoadingList(false);
      }
    };
    void load();
    return () => {
      active = false;
    };
  }, [player.id]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);

    const trimmed = message.trim();
    if (trimmed.length < minLength) {
      setError(`Bitte schreibe mindestens ${minLength} Zeichen.`);
      return;
    }

    setSubmitting(true);
    try {
      if (isContact) {
        await api.submitPrivacyInquiry({
          name: contactName.trim(),
          reply_contact: replyContact.trim(),
          message: trimmed,
          website,
        });
        setMessage('');
        setNotice(
          'Deine Kontakt-/Datenschutzanfrage wurde sicher und rate-limitiert an den Admin übermittelt. Vielen Dank!'
        );
      } else {
        const created = await api.submitFeedback(player.id, category, trimmed);
        setItems((prev) => [created, ...prev]);
        setMessage('');
        setNotice('Vielen Dank! Deine Idee wurde gespeichert und an den Admin gesendet.');
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Einreichung konnte nicht gesendet werden.');
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[1px]"
      onClick={onClose}
    >
      <div
        className="w-full max-w-lg max-h-[90vh] overflow-y-auto rounded-2xl border border-borderline bg-white p-5 sm:p-6 shadow-xl animate-fade-in"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-surface text-brand">
              <MessageSquarePlus className="h-5 w-5" />
            </div>
            <div>
              <h2 className="text-lg font-extrabold text-ink">
                Kontakt, Wunsch &amp; Verbesserung
              </h2>
              <p className="text-xs text-ink-muted">
                Ideen, Kategorien, Fehler oder Datenschutzanfragen direkt an den Admin senden.
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1.5 text-ink-subtle hover:bg-surface hover:text-ink"
            aria-label="Schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        {/* Form */}
        <form onSubmit={(e) => void handleSubmit(e)} className="mt-5 space-y-4">
          <div>
            <span className="label-text">Art der Nachricht</span>
            <div className="grid grid-cols-2 gap-2">
              {CATEGORIES.map(({ id, label, icon: Icon }) => {
                const active = category === id;
                const isWide = id === 'contact';
                return (
                  <button
                    key={id}
                    type="button"
                    onClick={() => {
                      setCategory(id);
                      setError(null);
                      setNotice(null);
                    }}
                    className={`flex items-center gap-2 rounded-xl border px-3 py-2.5 text-left text-xs font-semibold transition-colors ${
                      isWide ? 'col-span-2' : ''
                    } ${
                      active
                        ? 'border-brand bg-surface text-brand-dark'
                        : 'border-borderline bg-white text-ink-muted hover:bg-surface/50'
                    }`}
                  >
                    <Icon
                      className={`h-4 w-4 shrink-0 ${active ? 'text-brand' : 'text-ink-subtle'}`}
                    />
                    <span>{label}</span>
                  </button>
                );
              })}
            </div>
          </div>

          {isContact && (
            <>
              {/* Unsichtbares Honeypot-Feld gegen Bots */}
              <div className="hidden" aria-hidden="true">
                <label htmlFor="feedback-website">Website</label>
                <input
                  id="feedback-website"
                  type="text"
                  tabIndex={-1}
                  autoComplete="off"
                  value={website}
                  onChange={(e) => setWebsite(e.target.value)}
                />
              </div>

              <div className="rounded-xl border border-slate-200 bg-slate-50 px-3 py-2 text-[11px] leading-relaxed text-ink-muted dark:border-slate-700/70 dark:bg-slate-900/40">
                <strong>Limitierungen:</strong> Max. 3 Anfragen pro 60 Minuten (pro IP-Hash) ·
                Nachricht 10–900 Zeichen · Name (max. 60) &amp; Antwort-E-Mail (max. 120) optional ·
                keine E-Mail-Adresse im Quelltext.
              </div>

              <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                <input
                  type="text"
                  maxLength={60}
                  value={contactName}
                  onChange={(e) => setContactName(e.target.value)}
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
            </>
          )}

          <div>
            <div className="mb-1.5 flex items-center justify-between">
              <label
                htmlFor="feedback-message"
                className="text-xs font-semibold uppercase tracking-wide text-ink-subtle"
              >
                Deine Nachricht
              </label>
              <span className="text-[11px] tabular-nums text-ink-subtle">
                {message.trim().length}/{maxLength} (mind. {minLength})
              </span>
            </div>
            <textarea
              id="feedback-message"
              required
              minLength={minLength}
              maxLength={maxLength}
              rows={4}
              value={message}
              onChange={(e) => setMessage(e.target.value)}
              placeholder={
                isContact
                  ? 'Deine Frage oder dein Anliegen (z. B. zum Datenschutz) …'
                  : 'z. B. Ich wünsche mir eine Kategorie zu Filmen aus den 80ern oder…'
              }
              className="input-field resize-none"
            />
            {!isContact && (
              <p className="mt-1 text-[11px] text-ink-subtle">
                Limitierung: 3–1.000 Zeichen · Antworten des Admins erscheinen unten im Verlauf.
              </p>
            )}
          </div>

          {error && (
            <div className="rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs font-medium text-wrong">
              {error}
            </div>
          )}

          {notice && (
            <div className="flex items-center gap-2 rounded-xl border border-emerald-200 bg-correct-soft px-3.5 py-2.5 text-xs font-semibold text-correct">
              <CheckCircle2 className="h-4 w-4 shrink-0" />
              <span>{notice}</span>
            </div>
          )}

          <button type="submit" disabled={submitting} className="btn-primary w-full">
            <Send className="h-4 w-4" />
            <span>
              {submitting
                ? 'Wird gesendet…'
                : isContact
                  ? 'Anfrage absenden'
                  : 'Einreichung absenden'}
            </span>
          </button>
        </form>

        {/* Player's own history */}
        <div className="mt-6 border-t border-borderline pt-4">
          <h3 className="mb-2.5 text-xs font-bold uppercase tracking-wide text-ink-subtle">
            Deine bisherigen Einreichungen ({items.length})
          </h3>
          {loadingList ? (
            <p className="text-xs text-ink-subtle">Lade…</p>
          ) : items.length === 0 ? (
            <p className="text-xs text-ink-subtle">
              Du hast bisher noch keine Wünsche oder Verbesserungen eingereicht.
            </p>
          ) : (
            <div className="space-y-2.5">
              {items.map((item) => {
                const isDone = item.status === 'done';
                return (
                  <div
                    key={item.id}
                    className={`rounded-xl border p-3 text-xs ${
                      isDone
                        ? 'border-emerald-200 bg-surface/70'
                        : 'border-borderline bg-canvas'
                    }`}
                  >
                    <div className="mb-1 flex flex-wrap items-center justify-between gap-2">
                      <span className="rounded-md bg-white px-2 py-0.5 text-[11px] font-semibold text-ink-muted border border-borderline">
                        {CATEGORY_LABEL[item.category]}
                      </span>
                      <span
                        className={`inline-flex items-center gap-1 rounded-full px-2 py-0.5 text-[10px] font-bold ${
                          isDone
                            ? 'bg-correct-soft text-correct'
                            : 'bg-accent-soft text-amber-800'
                        }`}
                      >
                        {isDone ? (
                          <>
                            <CheckCircle2 className="h-3 w-3" />
                            Erledigt
                          </>
                        ) : (
                          <>
                            <Clock className="h-3 w-3" />
                            Offen
                          </>
                        )}
                      </span>
                    </div>
                    <p className="whitespace-pre-wrap text-ink">{item.message}</p>
                    {item.admin_note && (
                      <div className="mt-2 rounded-lg border border-borderline bg-white px-2.5 py-1.5 text-[11px] text-ink-muted">
                        <strong className="text-brand-dark">Antwort Admin:</strong>{' '}
                        {item.admin_note}
                      </div>
                    )}
                    <div className="mt-1.5 text-[10px] text-ink-subtle">
                      Eingereicht am {formatGermanDate(item.created_at)}
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
