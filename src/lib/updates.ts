export type Update = { id: string; title: string; body: string; photo_url: string | null; event_date: string | null; kind: 'news' | 'event'; created_at: string };
// Runs at build time, so updates are in the page HTML and Google can index them.
export async function getUpdates(): Promise<Update[]> {
  const url = import.meta.env.PUBLIC_SUPABASE_URL, key = import.meta.env.PUBLIC_SUPABASE_ANON_KEY;
  if (!url || !key) return [];
  try {
    const r = await fetch(`${url}/rest/v1/updates?published=eq.true&order=created_at.desc&limit=30`, { headers: { apikey: key, Authorization: `Bearer ${key}` } });
    return r.ok ? await r.json() : [];
  } catch { return []; }
}
