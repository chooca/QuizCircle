import React, { useEffect, useState } from 'react';
import {
  X,
  UserPlus,
  Copy,
  Check,
  Mail,
  MessageCircle,
  Users,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';
import { formatGermanDate } from '../lib/scoring';
import type { PlayerProfile, ReferralPlayer } from '../types';

interface InviteModalProps {
  player: PlayerProfile;
  onClose: () => void;
}

export const InviteModal: React.FC<InviteModalProps> = ({ player, onClose }) => {
  const [groupCode, setGroupCode] = useState<string>('');
  const [includeCode, setIncludeCode] = useState(true);
  const [referrals, setReferrals] = useState<ReferralPlayer[]>([]);
  const [loading, setLoading] = useState(true);

  const [copiedLink, setCopiedLink] = useState(false);
  const [copiedMsg, setCopiedMsg] = useState(false);

  const baseUrl = `${window.location.origin}${window.location.pathname}`;
  const inviteUrl = `${baseUrl}#/?ref=${encodeURIComponent(player.id)}`;

  useEffect(() => {
    let active = true;
    const load = async () => {
      try {
        const [code, refs] = await Promise.all([
          api.getGroupCodeForInvite(player.id, player.recovery_code),
          api.getMyReferrals(player.id, player.recovery_code),
        ]);
        if (!active) return;
        setGroupCode(code);
        setReferrals(refs);
      } catch {
        // Fallback silently if RPC fails
      } finally {
        if (active) setLoading(false);
      }
    };
    void load();
    return () => {
      active = false;
    };
  }, [player.id, player.recovery_code]);

  const inviteMessage =
    `Hallo! Ich lade dich herzlich zu unserem Gruppen-Quiz „${APP_CONFIG.appName}“ ein.\n\n` +
    `Hier geht's direkt zum Mitspielen:\n${inviteUrl}\n` +
    (includeCode && groupCode
      ? `\nGruppen-Zugangscode: ${groupCode}\n`
      : `\nDen Gruppen-Zugangscode schicke ich dir gerne direkt dazu.\n`) +
    `\nViele Grüße, ${player.name}`;

  const emailSubject = `Einladung zu ${APP_CONFIG.appName} – unser Gruppen-Quizduell`;
  const mailtoUrl = `mailto:?subject=${encodeURIComponent(emailSubject)}&body=${encodeURIComponent(
    inviteMessage
  )}`;
  const whatsappUrl = `https://wa.me/?text=${encodeURIComponent(inviteMessage)}`;

  const handleCopyLink = async () => {
    try {
      await navigator.clipboard.writeText(inviteUrl);
      setCopiedLink(true);
      setTimeout(() => setCopiedLink(false), 2000);
    } catch {
      // Ignore
    }
  };

  const handleCopyMessage = async () => {
    try {
      await navigator.clipboard.writeText(inviteMessage);
      setCopiedMsg(true);
      setTimeout(() => setCopiedMsg(false), 2000);
    } catch {
      // Ignore
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[2px]"
      role="dialog"
      aria-modal="true"
      aria-labelledby="invite-modal-title"
    >
      <div className="card max-h-[90vh] w-full max-w-lg overflow-y-auto p-6 shadow-xl animate-fade-in">
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-brand-soft text-brand-dark">
              <UserPlus className="h-5 w-5" />
            </div>
            <div>
              <h2 id="invite-modal-title" className="text-lg font-bold text-ink">
                Freunde einladen
              </h2>
              <p className="text-xs text-ink-muted">
                Dein Link gilt dauerhaft für alle, die ihn öffnen – jeder kann sich darüber anmelden und wird dir automatisch zugeordnet.
              </p>
            </div>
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

        {/* Personal Link */}
        <div className="mt-5 rounded-xl border border-slate-200 bg-slate-50 p-3.5">
          <div className="text-[11px] font-semibold uppercase tracking-wide text-ink-subtle">
            Dein persönlicher Einladungslink
          </div>
          <div className="mt-1.5 flex items-center gap-2">
            <input
              type="text"
              readOnly
              value={inviteUrl}
              className="input-field bg-white py-2 font-mono text-xs text-ink-muted"
            />
            <button
              type="button"
              onClick={() => void handleCopyLink()}
              className="btn-secondary shrink-0 px-3 py-2 text-xs"
            >
              {copiedLink ? (
                <>
                  <Check className="h-3.5 w-3.5 text-correct" />
                  <span>Kopiert</span>
                </>
              ) : (
                <>
                  <Copy className="h-3.5 w-3.5" />
                  <span>Link</span>
                </>
              )}
            </button>
          </div>
        </div>

        {/* Group Code Toggle */}
        <label className="mt-3 flex cursor-pointer items-center gap-2.5 text-xs text-ink-muted">
          <input
            type="checkbox"
            checked={includeCode}
            onChange={(e) => setIncludeCode(e.target.checked)}
            className="h-4 w-4 rounded border-slate-300 text-brand focus:ring-brand/30"
          />
          <span>
            Gruppen-Zugangscode automatisch in die Einladung einfügen
            {groupCode ? (
              <code className="ml-1.5 rounded bg-slate-100 px-1.5 py-0.5 font-mono font-semibold text-ink">
                {groupCode}
              </code>
            ) : null}
          </span>
        </label>

        {/* Preview */}
        <div className="mt-4">
          <div className="mb-1.5 text-[11px] font-semibold uppercase tracking-wide text-ink-subtle">
            Vorschau der Nachricht
          </div>
          <div className="whitespace-pre-line rounded-xl border border-slate-200 bg-white p-3.5 text-xs leading-relaxed text-ink-muted">
            {inviteMessage}
          </div>
        </div>

        {/* Share Buttons */}
        <div className="mt-4 grid grid-cols-1 gap-2 sm:grid-cols-2">
          <a
            href={whatsappUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="inline-flex items-center justify-center gap-2 rounded-xl bg-emerald-600 px-4 py-3 text-sm font-semibold text-white transition-colors hover:bg-emerald-700"
          >
            <MessageCircle className="h-4 w-4" />
            <span>Per WhatsApp</span>
          </a>
          <a
            href={mailtoUrl}
            className="btn-primary py-3"
          >
            <Mail className="h-4 w-4" />
            <span>Per E-Mail</span>
          </a>
        </div>

        <button
          type="button"
          onClick={() => void handleCopyMessage()}
          className="btn-secondary mt-2 w-full py-2.5 text-xs"
        >
          {copiedMsg ? (
            <>
              <Check className="h-3.5 w-3.5 text-correct" />
              <span>Einladungstext kopiert</span>
            </>
          ) : (
            <>
              <Copy className="h-3.5 w-3.5" />
              <span>Komplette Nachricht kopieren</span>
            </>
          )}
        </button>

        {/* Referred Players List */}
        <div className="mt-5 border-t border-slate-100 pt-4">
          <div className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink-subtle">
            <Users className="h-3.5 w-3.5" />
            <span>Von dir eingeladen ({referrals.length})</span>
          </div>

          {loading ? (
            <p className="mt-2 text-xs text-ink-subtle">Lade Liste…</p>
          ) : referrals.length === 0 ? (
            <p className="mt-2 text-xs text-ink-muted">
              Noch hat sich niemand über deinen Einladungslink registriert.
            </p>
          ) : (
            <div className="mt-2 divide-y divide-slate-100 rounded-xl border border-slate-200 bg-slate-50/70 dark:divide-slate-700/70 dark:border-slate-700 dark:bg-slate-900/70">
              {referrals.map((r) => (
                <div
                  key={r.id}
                  className="flex items-center justify-between px-3.5 py-2 text-xs"
                >
                  <span className="font-semibold text-ink">{r.name}</span>
                  <span className="text-ink-subtle">{formatGermanDate(r.created_at)}</span>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
