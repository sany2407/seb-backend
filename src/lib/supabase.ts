import { createClient, SupabaseClient } from "@supabase/supabase-js";
import { env, assertSupabase } from "../env";

let client: SupabaseClient | null = null;

/** Service-role client — bypasses RLS. Never expose to the browser.
 *
 *  Supabase's new sb_secret_* keys must be sent on the `apikey` header,
 *  not as `Authorization: Bearer`. We set both so the client works with
 *  both legacy service_role JWTs and new secret keys.
 */
export function db(): SupabaseClient {
  assertSupabase();
  if (!client) {
    client = createClient(env.supabaseUrl, env.supabaseServiceKey, {
      auth: {
        persistSession: false,
        autoRefreshToken: false,
        detectSessionInUrl: false,
      },
      global: {
        headers: {
          apikey: env.supabaseServiceKey,
          Authorization: `Bearer ${env.supabaseServiceKey}`,
        },
      },
    });
  }
  return client;
}

export function isDbConfigured(): boolean {
  return Boolean(env.supabaseUrl && env.supabaseServiceKey);
}
