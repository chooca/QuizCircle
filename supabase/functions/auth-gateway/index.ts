import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
};

async function sha256Hex(input: string): Promise<string> {
  const data = new TextEncoder().encode(input);
  const hashBuffer = await crypto.subtle.digest('SHA-256', data);
  return Array.from(new Uint8Array(hashBuffer))
    .map((b) => b.toString(16).padStart(2, '0'))
    .join('');
}

function extractClientIp(req: Request): string {
  const cf = req.headers.get('cf-connecting-ip');
  if (cf && cf.trim()) return cf.trim();
  const xff = req.headers.get('x-forwarded-for');
  if (xff && xff.trim()) return xff.split(',')[0].trim();
  const realIp = req.headers.get('x-real-ip');
  if (realIp && realIp.trim()) return realIp.trim();
  return 'unknown';
}

function jsonResponse(body: Record<string, unknown>, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, 'Content-Type': 'application/json' },
  });
}

Deno.serve(async (req: Request) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders });
  }

  if (req.method !== 'POST') {
    return jsonResponse({ ok: false, error: 'Method not allowed' }, 405);
  }

  const supabaseUrl = Deno.env.get('SUPABASE_URL');
  const serviceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY');
  if (!supabaseUrl || !serviceRoleKey) {
    return jsonResponse({ ok: false, error: 'Server configuration error' }, 500);
  }

  let body: Record<string, unknown>;
  try {
    body = (await req.json()) as Record<string, unknown>;
  } catch {
    return jsonResponse({ ok: false, error: 'Invalid JSON payload' }, 400);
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
        if (error) return jsonResponse({ ok: false, error: error.message }, 400);
        return jsonResponse((data ?? { ok: false, error: 'Login failed' }) as Record<string, unknown>);
      }

      case 'verify_group_code': {
        const { data, error } = await admin.rpc('verify_group_code_ip', {
          p_code: String(body.code ?? ''),
          p_client_ip_hash: ipHash,
        });
        if (error) return jsonResponse({ ok: false, error: error.message }, 400);
        return jsonResponse((data ?? { ok: false, valid: false }) as Record<string, unknown>);
      }

      case 'recover_player': {
        const { data, error } = await admin.rpc('recover_player_ip', {
          p_recovery_code: String(body.recovery_code ?? ''),
          p_client_ip_hash: ipHash,
        });
        if (error) return jsonResponse({ ok: false, error: error.message }, 400);
        return jsonResponse((data ?? { ok: false, error: 'Recovery failed' }) as Record<string, unknown>);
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
        if (error) return jsonResponse({ ok: false, error: error.message }, 400);
        return jsonResponse((data ?? { ok: false, error: 'Registration failed' }) as Record<string, unknown>);
      }

      default:
        return jsonResponse({ ok: false, error: 'Unknown action' }, 400);
    }
  } catch (err) {
    return jsonResponse(
      { ok: false, error: err instanceof Error ? err.message : 'Unexpected server error' },
      500
    );
  }
});
