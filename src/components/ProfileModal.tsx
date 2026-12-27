import React, { useState } from 'react';
import { Copy, Check, LogOut, X, KeyRound, Mail } from 'lucide-react';
import type { PlayerProfile } from '../types';

interface ProfileModalProps {
  player: PlayerProfile;
  onClose: () => void;
  onLogout: () => void;
}

export const ProfileModal: React.FC<ProfileModalProps> = ({
  player,
  onClose,
  onLogout,
}) => {
  const [copied, setCopied] = useState(false);

  const handleCopy = async () => {
    try {
      await navigator.clipboard.writeText(player.recovery_code);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Fallback ignored
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/40 p-4 backdrop-blur-[2px]"
      role="dialog"
      aria-modal="true"
      aria-labelledby="profile-modal-title"
    >
      <div className="card w-full max-w-md p-6 shadow-xl animate-fade-in">
        <div className="flex items-start justify-between gap-4">
          <div>
            <h2 id="profile-modal-title" className="text-lg font-bold text-ink">
              Dein Spielerprofil
            </h2>
            <p className="mt-0.5 text-sm text-ink-muted">{player.name}</p>
          </div>
          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1.5 text-ink-subtle hover:bg-slate-100 hover:text-ink"
            aria-label="Schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="mt-5 rounded-xl border border-slate-200 bg-slate-50 p-4">
          <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
            <KeyRound className="h-3.5 w-3.5" />
            <span>Persönlicher Wiederherstellungscode</span>
          </div>
          <div className="mt-2 flex items-center justify-between gap-3">
            <code className="font-mono text-xl font-bold tracking-widest text-ink">
              {player.recovery_code}
            </code>
            <button
              type="button"
              onClick={handleCopy}
              className="btn-secondary px-3 py-2 text-xs"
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
          <p className="mt-2 text-xs leading-relaxed text-ink-muted">
            Bewahre diesen Code gut auf. Damit kannst du deinen Spielstand jederzeit auf
            einem anderen Smartphone oder Computer wiederherstellen.
          </p>
        </div>

        {player.email && (
          <div className="mt-3 flex items-center gap-2 rounded-xl border border-slate-200 bg-white px-3.5 py-2.5 text-xs text-ink-muted">
            <Mail className="h-4 w-4 shrink-0 text-ink-subtle" />
            <span className="truncate">{player.email}</span>
            {player.email_opt_in && (
              <span className="ml-auto shrink-0 rounded-full bg-brand-soft px-2 py-0.5 text-[11px] font-semibold text-brand-dark">
                Updates aktiv
              </span>
            )}
          </div>
        )}

        <div className="mt-6 flex items-center justify-between gap-3">
          <button
            type="button"
            onClick={onLogout}
            className="btn-danger"
          >
            <LogOut className="h-4 w-4" />
            <span>Abmelden</span>
          </button>
          <button type="button" onClick={onClose} className="btn-primary px-5">
            Fertig
          </button>
        </div>
      </div>
    </div>
  );
};
