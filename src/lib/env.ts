// Supabase keys under whichever names the Vercel ↔ Supabase integration created.
// (Newer projects use "publishable"/"secret" keys; older ones "anon"/"service_role".)
function first(...vals: (string | undefined)[]) {
  return vals.find((v) => v && v.length > 0) ?? "";
}

export const SUPABASE_URL = first(
  process.env.NEXT_PUBLIC_SUPABASE_URL,
  process.env.SUPABASE_URL,
);

export const SUPABASE_PUBLIC_KEY = first(
  process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY,
  process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY,
  process.env.SUPABASE_PUBLISHABLE_KEY,
  process.env.SUPABASE_ANON_KEY,
);

export const SUPABASE_SECRET_KEY = first(
  process.env.SUPABASE_SERVICE_ROLE_KEY,
  process.env.SUPABASE_SECRET_KEY,
);
