import React from 'react';
import { Database, AlertTriangle } from 'lucide-react';

export const SetupNotice: React.FC = () => {
  return (
    <div className="flex min-h-screen items-center justify-center bg-canvas p-4">
      <div className="card w-full max-w-lg p-6 sm:p-8 animate-fade-in">
        <div className="mb-4 flex h-12 w-12 items-center justify-center rounded-2xl bg-amberwarm-soft text-amberwarm">
          <AlertTriangle className="h-6 w-6" />
        </div>
        <h1 className="text-xl font-bold text-ink">Supabase noch nicht verbunden</h1>
        <p className="mt-2 text-sm leading-relaxed text-ink-muted">
          Für diese App fehlen aktuell die Umgebungsvariablen{' '}
          <code className="rounded bg-slate-100 px-1.5 py-0.5 text-xs font-semibold">
            VITE_SUPABASE_URL
          </code>{' '}
          und{' '}
          <code className="rounded bg-slate-100 px-1.5 py-0.5 text-xs font-semibold">
            VITE_SUPABASE_ANON_KEY
          </code>
          .
        </p>
        <div className="mt-5 rounded-xl border border-slate-200 bg-slate-50 p-4 text-xs leading-relaxed text-ink-muted">
          <div className="mb-2 flex items-center gap-2 font-semibold text-ink">
            <Database className="h-4 w-4" />
            <span>Kurzanleitung</span>
          </div>
          <ol className="list-decimal space-y-1.5 pl-4">
            <li>Kostenloses Projekt bei Supabase erstellen und <code className="font-mono">supabase/schema.sql</code> ausführen.</li>
            <li>Lokal eine <code className="font-mono">.env</code>-Datei anlegen (Vorlage: <code className="font-mono">.env.example</code>).</li>
            <li>Auf GitHub unter <strong>Settings → Secrets and variables → Actions</strong> beide Werte als Secrets speichern.</li>
          </ol>
        </div>
      </div>
    </div>
  );
};
