import { createClient, type SupabaseClient } from '@supabase/supabase-js';
import { APP_CONFIG } from '../config';

let client: SupabaseClient | null = null;

export function getSupabaseClient(): SupabaseClient {
  if (!APP_CONFIG.isConfigured) {
    throw new Error(
      'Supabase ist noch nicht konfiguriert. Bitte hinterlege VITE_SUPABASE_URL und VITE_SUPABASE_ANON_KEY.'
    );
  }
  if (!client) {
    client = createClient(APP_CONFIG.supabaseUrl, APP_CONFIG.supabaseAnonKey, {
      auth: {
        persistSession: false,
        autoRefreshToken: false,
      },
    });
  }
  return client;
}
