import React, { useState } from 'react';
import { Heart, X, Send, CheckCircle2 } from 'lucide-react';
import { api } from '../lib/api';
import { ChampionCrown } from './ChampionCrown';
import type { PlayerProfile } from '../types';

interface SendHeartModalProps {
  sender: PlayerProfile;
  recipientId: string;
  recipientName: string;
  duelId?: string | null;
  onClose: () => void;
  onSent?: () => void;
}

const PRESET_MESSAGES = [
  'Stark gespielt!',
  'Knappes Duell!',
  'Danke für die Runde!',
  'Respekt für das Wissen!',
  'Hat richtig Spaß gemacht!',
  'Lust auf eine Revanche?',
  'Mega starke Serie!',
  'Schön, dass du dabei bist!',
  'Liebe Grüße!',
  'Nächstes Mal krieg ich dich!',
  'Echt beeindruckend!',
  'Weiter so!',
];

export const SendHeartModal: React.FC<SendHeartModalProps> = ({
  sender,
  recipientId,
  recipientName,
  duelId = null,
  onClose,
  onSent,
}) => {
  const [message, setMessage] = useState('');
  const [sending, setSending] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [sent, setSent] = useState(false);

  const handleSend = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setSending(true);
    try {
      await api.sendHeart(sender.id, recipientId, message.trim() || undefined, duelId);
      setSent(true);
      onSent?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Herz konnte nicht gesendet werden.');
    } finally {
      setSending(false);
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[1px]"
      onClick={onClose}
    >
      <div
        className="w-full max-w-md rounded-2xl border border-borderline bg-white p-5 sm:p-6 shadow-xl animate-fade-in"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-rose-100 text-rose-500">
              <Heart className="h-5 w-5 fill-rose-500" />
            </div>
            <div>
              <h2 className="text-lg font-extrabold text-ink">Herz senden</h2>
              <p className="inline-flex flex-wrap items-center gap-1 text-xs text-ink-muted">
                <span>Anerkennung an</span>
                <strong className="inline-flex items-center gap-1 text-ink">
                  {recipientName}
                  <ChampionCrown userId={recipientId} name={recipientName} compact />
                </strong>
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

        {sent ? (
          <div className="mt-5 space-y-4 text-center">
            <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-correct-soft text-correct">
              <CheckCircle2 className="h-6 w-6" />
            </div>
            <p className="text-sm font-semibold text-ink">
              Du hast{' '}
              <span className="inline-flex items-center gap-1 text-rose-600">
                {recipientName}
                <ChampionCrown userId={recipientId} name={recipientName} compact />
              </span>{' '}
              ein ❤️ geschickt!
            </p>
            <button type="button" onClick={onClose} className="btn-primary w-full">
              Fertig
            </button>
          </div>
        ) : (
          <form onSubmit={(e) => void handleSend(e)} className="mt-4 space-y-4">
            <div>
              <span className="label-text">Kurze Nachricht (optional)</span>
              <div className="mb-2 flex flex-wrap gap-1.5">
                {PRESET_MESSAGES.map((preset) => (
                  <button
                    key={preset}
                    type="button"
                    onClick={() => setMessage(preset)}
                    className={`rounded-full border px-2.5 py-1 text-[11px] font-medium transition-colors ${
                      message === preset
                        ? 'border-rose-300 bg-rose-50 text-rose-700'
                        : 'border-borderline bg-canvas text-ink-muted hover:bg-surface'
                    }`}
                  >
                    {preset}
                  </button>
                ))}
              </div>
              <textarea
                rows={2}
                maxLength={200}
                value={message}
                onChange={(e) => setMessage(e.target.value)}
                placeholder="z. B. Mega gute Runde!"
                className="input-field resize-none text-sm"
              />
              <div className="mt-1 text-right text-[11px] tabular-nums text-ink-subtle">
                {message.length}/200
              </div>
            </div>

            {error && (
              <div className="rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs font-medium text-wrong">
                {error}
              </div>
            )}

            <div className="flex gap-2">
              <button
                type="button"
                onClick={onClose}
                className="btn-secondary flex-1 py-2.5 text-sm"
              >
                Abbrechen
              </button>
              <button
                type="submit"
                disabled={sending}
                className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-rose-500 px-4 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-rose-600 disabled:opacity-50"
              >
                <Send className="h-4 w-4" />
                <span>{sending ? 'Sende…' : 'Herz senden'}</span>
              </button>
            </div>
          </form>
        )}
      </div>
    </div>
  );
};
