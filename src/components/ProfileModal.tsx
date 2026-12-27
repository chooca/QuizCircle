import React, { useState } from 'react';
import { Copy, Check, LogOut, X, KeyRound, Mail, Pencil } from 'lucide-react';
import { api } from '../lib/api';
import { saveStoredPlayer } from '../lib/storage';
import type { PlayerProfile } from '../types';

interface ProfileModalProps {
  player: PlayerProfile;
  onClose: () => void;
  onLogout: () => void;
  onPlayerUpdated: (player: PlayerProfile) => void;
}

export const ProfileModal: React.FC<ProfileModalProps> = ({
  player,
  onClose,
  onLogout,
  onPlayerUpdated,
}) => {
  const [copied, setCopied] = useState(false);
  const [editingName, setEditingName] = useState(false);
  const [nameInput, setNameInput] = useState(player.name);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [savedNotice, setSavedNotice] = useState<string | null>(null);

  const handleCopy = async () => {
    try {
      await navigator.clipboard.writeText(player.recovery_code);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Fallback ignored
    }
  };

  const handleSaveName = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setSavedNotice(null);

    const trimmed = nameInput.trim();
    if (trimmed.length < 2 || trimmed.length > 28) {
      setError('Der Spielername muss zwischen 2 und 28 Zeichen lang sein.');
      return;
    }
    if (trimmed === player.name) {
      setEditingName(false);
      return;
    }

    setSaving(true);
    try {
      const updated = await api.updatePlayerName(player.id, player.recovery_code, trimmed);
      saveStoredPlayer(updated);
      onPlayerUpdated(updated);
      setEditingName(false);
      setSavedNotice('Dein Spielername wurde geändert.');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Name konnte nicht geändert werden.');
    } finally {
      setSaving(false);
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
          <div className="min-w-0 flex-1">
            <h2 id="profile-modal-title" className="text-lg font-bold text-ink">
              Dein Spielerprofil
            </h2>

            {!editingName ? (
              <div className="mt-1 flex items-center gap-2">
                <span className="truncate text-sm font-medium text-ink-muted">
                  {player.name}
                </span>
                <button
                  type="button"
                  onClick={() => {
                    setNameInput(player.name);
                    setError(null);
                    setSavedNotice(null);
                    setEditingName(true);
                  }}
                  className="inline-flex items-center gap-1 rounded-lg px-2 py-0.5 text-xs font-semibold text-brand hover:bg-brand-soft/60"
                >
                  <Pencil className="h-3 w-3" />
                  <span>Name ändern</span>
                </button>
              </div>
            ) : (
              <form onSubmit={(e) => void handleSaveName(e)} className="mt-2.5 space-y-2">
                <div className="flex gap-2">
                  <input
                    type="text"
                    required
                    minLength={2}
                    maxLength={28}
                    value={nameInput}
                    onChange={(e) => setNameInput(e.target.value)}
                    placeholder="Neuer Spielername"
                    className="input-field py-2 text-sm"
                    autoFocus
                  />
                  <button
                    type="submit"
                    disabled={saving}
                    className="btn-primary shrink-0 px-3 py-2 text-xs"
                  >
                    {saving ? '…' : 'Speichern'}
                  </button>
                  <button
                    type="button"
                    disabled={saving}
                    onClick={() => {
                      setEditingName(false);
                      setError(null);
                    }}
                    className="btn-secondary shrink-0 px-2.5 py-2 text-xs"
                    aria-label="Abbrechen"
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
              </form>
            )}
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

        {error && (
          <div className="mt-3 rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2 text-xs font-medium text-wrong">
            {error}
          </div>
        )}

        {savedNotice && (
          <div className="mt-3 flex items-center gap-2 rounded-xl border border-emerald-200 bg-correct-soft px-3.5 py-2 text-xs font-semibold text-correct">
            <Check className="h-4 w-4 shrink-0" />
            <span>{savedNotice}</span>
          </div>
        )}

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
              onClick={() => void handleCopy()}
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
