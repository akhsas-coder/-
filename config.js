const SUPABASE_URL = "https://jnmtnlvtxxzgsmmpxqus.supabase.co";
const SUPABASE_KEY = "sb_publishable_7ytHRvKZlMe50CRzWDKpvA_Sqv-9C0n";
const db = supabase.createClient(SUPABASE_URL, SUPABASE_KEY);
const $ = id => document.getElementById(id);
const esc = s => String(s ?? "").replace(/[&<>"']/g, c => `&#${c.charCodeAt(0)};`);
