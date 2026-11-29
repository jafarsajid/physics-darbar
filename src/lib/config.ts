// Students log in with a username. Supabase Auth needs an email, so each
// username is mapped to an internal address that never receives mail.
export const LOGIN_EMAIL_DOMAIN = "users.physics-darbar.invalid";

export function usernameToEmail(username: string) {
  return `${normalizeUsername(username)}@${LOGIN_EMAIL_DOMAIN}`;
}

export function normalizeUsername(username: string) {
  return username.trim().toLowerCase();
}

export const USERNAME_PATTERN = /^[a-z0-9_.-]{3,32}$/;

export function generateTempPassword() {
  // Easy to read out over WhatsApp: no 0/O/1/l confusion
  const chars = "abcdefghjkmnpqrstuvwxyz23456789";
  const bytes = crypto.getRandomValues(new Uint8Array(8));
  return Array.from(bytes, (b) => chars[b % chars.length]).join("");
}
