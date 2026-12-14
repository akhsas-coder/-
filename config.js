// من Supabase: Project Settings ثم API. استخدم المفتاح العام فقط (anon / publishable)
const SUPABASE_URL = "PUT_URL_HERE";
const SUPABASE_KEY = "PUT_ANON_KEY_HERE";
const db = supabase.createClient(SUPABASE_URL, SUPABASE_KEY);
const $ = id => document.getElementById(id);
const esc = s => String(s ?? "").replace(/[&<>"']/g, c => `&#${c.charCodeAt(0)};`);
