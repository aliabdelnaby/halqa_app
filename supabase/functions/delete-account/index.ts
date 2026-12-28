// حذف الحساب نهائياً فوراً: يحذف مستخدم Auth، فتُحذف بياناته بالتتابع
// (cascade)، وتبقى جلساته ورسائله عند الطرف الآخر بلا صاحبها (set null).
// تُنشر بلا «Verify JWT with legacy secret» (قد يرفض مفاتيح التوقيع الجديدة)،
// والتحقق من هوية الطالب هنا في الكود عبر getUser.
import { createClient } from "npm:@supabase/supabase-js@2";

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });

Deno.serve(async (req) => {
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const url = Deno.env.get("SUPABASE_URL")!;
  const jwt = req.headers.get("Authorization")?.replace("Bearer ", "") ?? "";
  const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
    auth: { persistSession: false },
  });

  // الهوية من التوكن نفسه، لا من جسم الطلب، فلا يحذف أحد حساب غيره.
  const { data: { user }, error } = await admin.auth.getUser(jwt);
  if (error || !user) return json({ error: "unauthorized" }, 401);

  const { error: deleteError } = await admin.auth.admin.deleteUser(user.id);
  if (deleteError) return json({ error: "delete_failed" }, 500);
  return json({ deleted: true });
});
