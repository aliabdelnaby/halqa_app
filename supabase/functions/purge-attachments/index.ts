// حذف ملفات مرفقات الشات بعد attachment_retention_days (من app_settings):
// يحذف الملف من حاوية session-attachments عبر Storage API (الحذف من الجداول
// مباشرة ممنوع في Supabase)، ويعلّم الرسالة بـ attachment_deleted_at فلا
// تُعاد، وتبقى الرسالة نفسها فيظهر عند الطرفين «تعذّر فتح الملف».
// يشغّلها pg_cron يومياً. تُنشر بلا «Verify JWT»: لا تقبل مدخلات ولا تحذف إلا
// ما انتهت مدته أصلاً، فاستدعاؤها من غير الجدولة لا يضر.
import { createClient } from "npm:@supabase/supabase-js@2";

const bucket = "session-attachments";
// حد كل استدعاء، وما زاد يُحذف في اليوم التالي.
const batchSize = 100;
const maxBatches = 10;

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });

Deno.serve(async () => {
  const admin = createClient(
    Deno.env.get("SUPABASE_URL")!,
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
    { auth: { persistSession: false } },
  );

  const { data: setting } = await admin
    .from("app_settings")
    .select("value")
    .eq("key", "attachment_retention_days")
    .single();
  const days = Number(setting?.value ?? 30);
  const cutoff = new Date(Date.now() - days * 24 * 60 * 60 * 1000);

  let deleted = 0;
  for (let i = 0; i < maxBatches; i++) {
    const { data: rows, error } = await admin
      .from("session_messages")
      .select("id, attachment_path")
      .not("attachment_path", "is", null)
      .is("attachment_deleted_at", null)
      .lt("created_at", cutoff.toISOString())
      .limit(batchSize);
    if (error) return json({ error: "query_failed", deleted }, 500);
    if (!rows || rows.length === 0) break;

    // حذف ملف غير موجود لا يفشل، فتُعلَّم رسالته أيضاً.
    const { error: removeError } = await admin.storage
      .from(bucket)
      .remove(rows.map((r) => r.attachment_path as string));
    if (removeError) return json({ error: "remove_failed", deleted }, 500);

    const { error: markError } = await admin
      .from("session_messages")
      .update({ attachment_deleted_at: new Date().toISOString() })
      .in("id", rows.map((r) => r.id));
    if (markError) return json({ error: "mark_failed", deleted }, 500);

    deleted += rows.length;
    if (rows.length < batchSize) break;
  }
  return json({ deleted });
});
