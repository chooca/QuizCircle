import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';

const ALLOWED_ORIGINS = new Set([
  'https://quizcircle.de',
  'https://www.quizcircle.de',
  'https://chooca.github.io',
  'http://localhost:5173',
  'http://127.0.0.1:5173',
]);

function buildCorsHeaders(req: Request): Record<string, string> {
  const origin = (req.headers.get('origin') ?? '').trim();
  const headers: Record<string, string> = {
    'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
    'Access-Control-Allow-Methods': 'POST, OPTIONS',
    Vary: 'Origin',
  };
  if (origin && ALLOWED_ORIGINS.has(origin)) {
    headers['Access-Control-Allow-Origin'] = origin;
  }
  return headers;
}

function isOriginAllowed(req: Request): boolean {
  const origin = (req.headers.get('origin') ?? '').trim();
  // Browser-Requests senden immer einen Origin-Header; nicht-erlaubte fremde Origins blockieren.
  if (!origin) return true;
  return ALLOWED_ORIGINS.has(origin);
}

async function sha256Hex(input: string): Promise<string> {
  const data = new TextEncoder().encode(input);
  const hashBuffer = await crypto.subtle.digest('SHA-256', data);
  return Array.from(new Uint8Array(hashBuffer))
    .map((b) => b.toString(16).padStart(2, '0'))
    .join('');
}

const IP_PATTERN = /^(?:\d{1,3}\.){3}\d{1,3}$|^[0-9a-fA-F:]+$/;

function normalizeIp(raw: string | null | undefined): string | null {
  if (!raw) return null;
  const candidate = raw.trim();
  return candidate && IP_PATTERN.test(candidate) ? candidate : null;
}

function extractClientIp(req: Request): string {
  // Supabase Edge Functions laufen hinter Cloudflare – cf-connecting-ip wird von der Edge-Infrastruktur gesetzt.
  const cf = normalizeIp(req.headers.get('cf-connecting-ip'));
  if (cf) return cf;

  // Fallback nur auf den letzten (vom vertrauenswürdigen Reverse-Proxy angehängten) X-Forwarded-For-Eintrag,
  // niemals auf den ersten (potenziell vom Client gefälschten) Eintrag oder ein unprüfbares x-real-ip.
  const xff = req.headers.get('x-forwarded-for');
  if (xff && xff.trim()) {
    const parts = xff
      .split(',')
      .map((p) => p.trim())
      .filter(Boolean);
    if (parts.length > 0) {
      const rightmost = normalizeIp(parts[parts.length - 1]);
      if (rightmost) return rightmost;
    }
  }

  return 'unknown';
}

function jsonResponse(
  req: Request,
  body: Record<string, unknown>,
  status = 200
): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...buildCorsHeaders(req), 'Content-Type': 'application/json' },
  });
}

Deno.serve(async (req: Request) => {
  const corsHeaders = buildCorsHeaders(req);

  if (req.method === 'OPTIONS') {
    if (!isOriginAllowed(req)) {
      return new Response('Forbidden origin', { status: 403, headers: corsHeaders });
    }
    return new Response('ok', { headers: corsHeaders });
  }

  if (!isOriginAllowed(req)) {
    return jsonResponse(req, { ok: false, error: 'Origin not allowed' }, 403);
  }

  if (req.method !== 'POST') {
    return jsonResponse(req, { ok: false, error: 'Method not allowed' }, 405);
  }

  const supabaseUrl = Deno.env.get('SUPABASE_URL');
  const serviceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY');
  if (!supabaseUrl || !serviceRoleKey) {
    return jsonResponse(req, { ok: false, error: 'Server configuration error' }, 500);
  }

  let body: Record<string, unknown>;
  try {
    body = (await req.json()) as Record<string, unknown>;
  } catch {
    return jsonResponse(req, { ok: false, error: 'Invalid JSON payload' }, 400);
  }

  const action = String(body.action ?? '').trim();
  const clientIp = extractClientIp(req);
  const ipHash = await sha256Hex(`qc-ip-v1:${clientIp}`);

  const admin = createClient(supabaseUrl, serviceRoleKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });

  try {
    switch (action) {
      case 'admin_login': {
        const { data, error } = await admin.rpc('admin_login_ip', {
          p_password: String(body.password ?? ''),
          p_client_ip_hash: ipHash,
        });
        if (error) return jsonResponse(req, { ok: false, error: error.message }, 400);
        return jsonResponse(req, (data ?? { ok: false, error: 'Login failed' }) as Record<string, unknown>);
      }

      case 'verify_group_code': {
        const { data, error } = await admin.rpc('verify_group_code_ip', {
          p_code: String(body.code ?? ''),
          p_client_ip_hash: ipHash,
        });
        if (error) return jsonResponse(req, { ok: false, error: error.message }, 400);
        return jsonResponse(req, (data ?? { ok: false, valid: false }) as Record<string, unknown>);
      }

      case 'recover_player': {
        const { data, error } = await admin.rpc('recover_player_ip', {
          p_recovery_code: String(body.recovery_code ?? ''),
          p_client_ip_hash: ipHash,
        });
        if (error) return jsonResponse(req, { ok: false, error: error.message }, 400);
        return jsonResponse(req, (data ?? { ok: false, error: 'Recovery failed' }) as Record<string, unknown>);
      }

      case 'register_player': {
        const { data, error } = await admin.rpc('register_player_ip', {
          p_group_code: String(body.group_code ?? ''),
          p_name: String(body.name ?? ''),
          p_email: body.email ? String(body.email) : null,
          p_email_opt_in: Boolean(body.email_opt_in),
          p_invited_by: body.invited_by ? String(body.invited_by) : null,
          p_client_ip_hash: ipHash,
        });
        if (error) return jsonResponse(req, { ok: false, error: error.message }, 400);
        return jsonResponse(req, (data ?? { ok: false, error: 'Registration failed' }) as Record<string, unknown>);
      }

      case 'privacy_inquiry': {
        // Stiller Honeypot-Schutz gegen automatisierte Formular-Bots
        if (String(body.website ?? '').trim() !== '') {
          return jsonResponse(req, { ok: true });
        }
        const { data, error } = await admin.rpc('submit_privacy_inquiry_ip', {
          p_name: body.name ? String(body.name) : '',
          p_reply_contact: body.reply_contact ? String(body.reply_contact) : '',
          p_message: body.message ? String(body.message) : '',
          p_client_ip_hash: ipHash,
        });
        if (error) return jsonResponse(req, { ok: false, error: error.message }, 400);
        return jsonResponse(req, (data ?? { ok: false, error: 'Request failed' }) as Record<string, unknown>);
      }

      default:
        return jsonResponse(req, { ok: false, error: 'Unknown action' }, 400);
    }
  } catch (err) {
    return jsonResponse(
      req,
      { ok: false, error: err instanceof Error ? err.message : 'Unexpected server error' },
      500
    );
  }
});
