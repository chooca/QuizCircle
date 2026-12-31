import React, { useEffect, useState } from 'react';
import { Lock, UserPlus, KeyRound, ArrowRight, Check, Copy, Eye, EyeOff, ShieldCheck } from 'lucide-react';
import { APP_CONFIG } from '../config';
import { AppLogo } from '../components/AppLogo';
import { PrivacyModal } from '../components/PrivacyModal';
import { api } from '../lib/api';
import {
  clearPendingRef,
  loadPendingRef,
  saveStoredPlayer,
  setGroupCodeVerifiedLocally,
} from '../lib/storage';
import type { PlayerProfile } from '../types';

interface OnboardingViewProps {
  onAuthenticated: (player: PlayerProfile) => void;
}

type OnboardingTab = 'new' | 'recover';

export const OnboardingView: React.FC<OnboardingViewProps> = ({ onAuthenticated }) => {
  const [tab, setTab] = useState<OnboardingTab>('new');
  const [groupCode, setGroupCode] = useState('');
  const [showGroupCode, setShowGroupCode] = useState(false);
  const [codeVerified, setCodeVerified] = useState(false);
  const [privacyOpen, setPrivacyOpen] = useState(false);

  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [emailOptIn, setEmailOptIn] = useState(false);

  const [recoveryInput, setRecoveryInput] = useState('');
  const [showRecoveryCode, setShowRecoveryCode] = useState(false);
  const [createdPlayer, setCreatedPlayer] = useState<PlayerProfile | null>(null);
  const [copied, setCopied] = useState(false);

  const [inviterId, setInviterId] = useState<string | null>(null);

  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const refId = loadPendingRef();
    if (!refId) return;
    let active = true;
    const loadInviter = async () => {
      const info = await api.getInviteInfo(refId);
      if (active && info) {
        setInviterId(info.inviter_id);
      }
    };
    void loadInviter();
    return () => {
      active = false;
    };
  }, []);

  const handleVerifyCode = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    const trimmed = groupCode.trim();
    if (!trimmed) {
      setError('Bitte gib den Gruppen-Zugangscode ein.');
      return;
    }

    setLoading(true);
    try {
      const ok = await api.verifyGroupCode(trimmed);
      if (!ok) {
        setError('Dieser Zugangscode ist leider nicht korrekt.');
        return;
      }
      setGroupCodeVerifiedLocally(true);
      setCodeVerified(true);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Prüfung fehlgeschlagen.');
    } finally {
      setLoading(false);
    }
  };

  const handleRegister = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);

    if (name.trim().length < 2) {
      setError('Bitte gib einen Spielernamen mit mindestens 2 Zeichen ein.');
      return;
    }

    setLoading(true);
    try {
      const profile = await api.registerPlayer(
        groupCode.trim(),
        name.trim(),
        email.trim() || undefined,
        emailOptIn && Boolean(email.trim()),
        inviterId
      );
      clearPendingRef();
      saveStoredPlayer(profile);
      setCreatedPlayer(profile);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Registrierung fehlgeschlagen.');
    } finally {
      setLoading(false);
    }
  };

  const handleRecover = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    if (!recoveryInput.trim()) {
      setError('Bitte gib deinen Wiederherstellungscode ein.');
      return;
    }

    setLoading(true);
    try {
      const profile = await api.recoverPlayer(recoveryInput.trim());
      clearPendingRef();
      saveStoredPlayer(profile);
      onAuthenticated(profile);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Profil nicht gefunden.');
    } finally {
      setLoading(false);
    }
  };

  const handleCopyCode = async () => {
    if (!createdPlayer) return;
    try {
      await navigator.clipboard.writeText(createdPlayer.recovery_code);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Ignore clipboard failure
    }
  };

  if (createdPlayer) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-canvas p-4">
        <div className="card w-full max-w-md p-6 sm:p-8 animate-fade-in">
          <div className="mb-4 flex h-12 w-12 items-center justify-center rounded-2xl bg-correct-soft text-correct">
            <Check className="h-6 w-6" strokeWidth={2.5} />
          </div>
          <h1 className="text-xl font-bold text-ink">
            Willkommen, {createdPlayer.name}!
          </h1>
          <p className="mt-2 text-sm leading-relaxed text-ink-muted">
            Dein Profil ist angelegt und auf diesem Gerät gespeichert. Notiere dir bitte
            diesen persönlichen Wiederherstellungscode:
          </p>

          <div className="mt-5 rounded-xl border border-slate-200 bg-slate-50 p-4">
            <div className="text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              Dein Wiederherstellungscode
            </div>
            <div className="mt-2 flex items-center justify-between gap-3">
              <code className="font-mono text-2xl font-bold tracking-widest text-ink">
                {createdPlayer.recovery_code}
              </code>
              <button
                type="button"
                onClick={() => void handleCopyCode()}
                className="btn-secondary px-3 py-2 text-xs"
              >
                {copied ? <Check className="h-4 w-4 text-correct" /> : <Copy className="h-4 w-4" />}
                <span>{copied ? 'Kopiert' : 'Kopieren'}</span>
              </button>
            </div>
          </div>

          <p className="mt-3 text-xs text-ink-subtle">
            Du findest diesen Code später jederzeit oben rechts in deinem Profil.
          </p>

          <button
            type="button"
            onClick={() => onAuthenticated(createdPlayer)}
            className="btn-primary mt-6 w-full"
          >
            <span>Jetzt losspielen</span>
            <ArrowRight className="h-4 w-4" />
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="flex min-h-screen items-center justify-center bg-canvas p-4">
      <div className="w-full max-w-md animate-fade-in">
        {/* Brand Header */}
        <div className="mb-6 text-center">
          <AppLogo className="mx-auto mb-3 h-14 w-14" />
          <h1 className="text-2xl font-extrabold tracking-tight text-ink">
            {APP_CONFIG.appName}
          </h1>
          <p className="mt-1 text-sm text-ink-muted">
            Quiz für Friends&amp;Family
          </p>
        </div>

        <div className="card p-6 sm:p-7">
          {/* Mode Switch */}
          <div className="mb-5 grid grid-cols-2 gap-1 rounded-xl border border-borderline bg-canvas p-1">
            <button
              type="button"
              onClick={() => {
                setTab('new');
                setError(null);
              }}
              className={`rounded-lg px-3 py-2 text-xs font-semibold transition-colors ${
                tab === 'new'
                  ? 'bg-white text-ink shadow-sm'
                  : 'text-ink-muted hover:text-ink'
              }`}
            >
              Neu hier
            </button>
            <button
              type="button"
              onClick={() => {
                setTab('recover');
                setError(null);
              }}
              className={`rounded-lg px-3 py-2 text-xs font-semibold transition-colors ${
                tab === 'recover'
                  ? 'bg-white text-ink shadow-sm'
                  : 'text-ink-muted hover:text-ink'
              }`}
            >
              Profil wiederherstellen
            </button>
          </div>

          {error && (
            <div className="mb-4 rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs font-medium text-wrong">
              {error}
            </div>
          )}

          {tab === 'recover' ? (
            <form onSubmit={(e) => void handleRecover(e)} className="space-y-4">
              <div>
                <label htmlFor="recovery-code" className="label-text">
                  Wiederherstellungscode
                </label>
                <div className="relative">
                  <KeyRound className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-subtle" />
                  <input
                    id="recovery-code"
                    type={showRecoveryCode ? 'text' : 'password'}
                    value={recoveryInput}
                    onChange={(e) => setRecoveryInput(e.target.value.toUpperCase())}
                    placeholder="Hier Code eingeben"
                    className="input-field pl-10 pr-10 uppercase tracking-wider"
                    autoComplete="off"
                  />
                  <button
                    type="button"
                    onClick={() => setShowRecoveryCode((prev) => !prev)}
                    className="absolute right-2.5 top-2 rounded-lg p-1 text-ink-subtle hover:bg-slate-100 hover:text-ink dark:hover:bg-slate-800"
                    aria-label={showRecoveryCode ? 'Code verbergen' : 'Code anzeigen'}
                    title={showRecoveryCode ? 'Code verbergen' : 'Code anzeigen'}
                  >
                    {showRecoveryCode ? (
                      <EyeOff className="h-4 w-4" />
                    ) : (
                      <Eye className="h-4 w-4" />
                    )}
                  </button>
                </div>
                <p className="mt-1.5 text-xs text-ink-subtle">
                  Überträgt deinen bisherigen Spielstand und alle Duelle auf dieses Gerät.
                </p>
                <p className="mt-2 rounded-xl border border-slate-200 bg-slate-50 px-3 py-2 text-[11px] leading-relaxed text-ink-muted">
                  <strong>Code vergessen?</strong> Melde dich bitte beim Gruppen-Admin – er
                  kann dir jederzeit einen neuen Wiederherstellungscode erstellen.
                </p>
              </div>
              <button type="submit" disabled={loading} className="btn-primary w-full">
                <span>{loading ? 'Wird gesucht…' : 'Spielstand laden'}</span>
                <ArrowRight className="h-4 w-4" />
              </button>
            </form>
          ) : !codeVerified ? (
            <form onSubmit={(e) => void handleVerifyCode(e)} className="space-y-4">
              <div>
                <label htmlFor="group-code" className="label-text">
                  Gruppen-Zugangscode
                </label>
                <div className="relative">
                  <Lock className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-subtle" />
                  <input
                    id="group-code"
                    type={showGroupCode ? 'text' : 'password'}
                    value={groupCode}
                    onChange={(e) => setGroupCode(e.target.value)}
                    placeholder="Code eingeben…"
                    className="input-field pl-10 pr-10 uppercase tracking-wider"
                    autoComplete="off"
                    autoFocus
                  />
                  <button
                    type="button"
                    onClick={() => setShowGroupCode((prev) => !prev)}
                    className="absolute right-2.5 top-2 rounded-lg p-1 text-ink-subtle hover:bg-slate-100 hover:text-ink dark:hover:bg-slate-800"
                    aria-label={showGroupCode ? 'Code verbergen' : 'Code anzeigen'}
                    title={showGroupCode ? 'Code verbergen' : 'Code anzeigen'}
                  >
                    {showGroupCode ? (
                      <EyeOff className="h-4 w-4" />
                    ) : (
                      <Eye className="h-4 w-4" />
                    )}
                  </button>
                </div>
                <p className="mt-1.5 text-xs text-ink-subtle">
                  Den Zugangscode erhältst du vom Gruppen-Admin.
                </p>
              </div>
              <button type="submit" disabled={loading} className="btn-primary w-full">
                <span>{loading ? 'Prüfe Code…' : 'Zugang prüfen'}</span>
                <ArrowRight className="h-4 w-4" />
              </button>
            </form>
          ) : (
            <form onSubmit={(e) => void handleRegister(e)} className="space-y-4">
              <div className="flex items-center gap-2 rounded-xl border border-emerald-200 bg-correct-soft px-3.5 py-2 text-xs font-semibold text-correct">
                <Check className="h-4 w-4" />
                <span>Zugangscode bestätigt</span>
              </div>

              <div>
                <label htmlFor="player-name" className="label-text">
                  Spielername *
                </label>
                <div className="relative">
                  <UserPlus className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-subtle" />
                  <input
                    id="player-name"
                    type="text"
                    required
                    minLength={2}
                    maxLength={28}
                    value={name}
                    onChange={(e) => setName(e.target.value)}
                    placeholder="Dein eindeutiger Name"
                    className="input-field pl-10"
                    autoFocus
                  />
                </div>
              </div>

              <div>
                <label htmlFor="player-email" className="label-text">
                  E-Mail (optional)
                </label>
                <input
                  id="player-email"
                  type="email"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  placeholder="name@beispiel.de"
                  className="input-field"
                />
                <label className="mt-2.5 flex cursor-pointer items-start gap-2.5 text-xs leading-relaxed text-ink-muted">
                  <input
                    type="checkbox"
                    checked={emailOptIn}
                    onChange={(e) => setEmailOptIn(e.target.checked)}
                    className="mt-0.5 h-4 w-4 rounded border-slate-300 text-brand focus:ring-brand/30"
                  />
                  <span>
                    Ich möchte per E-Mail über neue Fragen und Funktionen informiert werden
                  </span>
                </label>
              </div>

              <button type="submit" disabled={loading} className="btn-primary w-full">
                <span>{loading ? 'Profil wird erstellt…' : 'Spielerprofil anlegen'}</span>
                <ArrowRight className="h-4 w-4" />
              </button>
            </form>
          )}
        </div>

        {/* Recovery Hint below Card */}
        <p className="mt-4 text-center text-xs leading-relaxed text-ink-muted">
          Du hast bereits ein Spielerprofil? Mit deinem{' '}
          <button
            type="button"
            onClick={() => {
              setTab('recover');
              setError(null);
            }}
            className="font-semibold text-brand hover:underline"
          >
            Wiederherstellungscode
          </button>{' '}
          kommst du jederzeit zurück in dein Profil. Code vergessen? Bitte melde dich beim
          Admin.
        </p>

        <div className="mt-4 text-center">
          <button
            type="button"
            onClick={() => setPrivacyOpen(true)}
            className="inline-flex items-center gap-1 rounded-lg px-2 py-1 text-[11px] font-medium text-ink-subtle transition-colors hover:bg-surface hover:text-ink"
          >
            <ShieldCheck className="h-3.5 w-3.5 text-brand" />
            <span>Datenschutz &amp; Hinweis</span>
          </button>
        </div>
      </div>

      {privacyOpen && <PrivacyModal onClose={() => setPrivacyOpen(false)} />}
    </div>
  );
};
