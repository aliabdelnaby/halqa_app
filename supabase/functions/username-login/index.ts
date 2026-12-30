// الدخول باسم المستخدم: الخادم يجد البريد ويسجّل الدخول، فيعيد الجلسة فقط.
// التطبيق لا يرى البريد أبداً. يُنشر بلا تحقق JWT لأنه يُستدعى قبل الدخول:
//   supabase functions deploy username-login --no-verify-jwt
import { createClient } from "npm:@supabase/supabase-js@2";

const usernamePattern = /^[A-Za-z0-9_]{3,20}$/;

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });

// رد واحد لكل فشل، فلا يكشف إن كان اسم المستخدم موجوداً.
const invalid = () => json({ error: "invalid_credentials" }, 401);

Deno.serve(async (req) => {
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const { username, password } = await req.json().catch(() => ({}));
  if (
    typeof username !== "string" || !usernamePattern.test(username) ||
    typeof password !== "string" || password.length === 0
  ) return invalid();

  const url = Deno.env.get("SUPABASE_URL")!;
  const options = { auth: { persistSession: false } };
  const admin = createClient(
    url,
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
    options,
  );

  const { data: email, error } = await admin.rpc("email_for_username", {
    p_username: username,
  });
  if (error || typeof email !== "string") return invalid();

  const anon = createClient(url, Deno.env.get("SUPABASE_ANON_KEY")!, options);
  const { data, error: signInError } = await anon.auth.signInWithPassword({
    email,
    password,
  });
  // Supabase لا يذكر البريد غير المؤكد إلا بعد صحة كلمة المرور، فإظهاره
  // لا يكشف حساباً لمن لا يعرف كلمة مروره. والبريد نفسه لا يُعاد للتطبيق.
  if (signInError?.code === "email_not_confirmed") {
    return json({ error: "email_not_confirmed" }, 403);
  }
  if (signInError || !data.session) return invalid();

  return json({
    access_token: data.session.access_token,
    refresh_token: data.session.refresh_token,
  });
});
