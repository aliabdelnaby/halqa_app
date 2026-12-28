import 'package:material_ui/material_ui.dart';

import '../../core/utils/l10n_extension.dart';
import 'app_snack_bar.dart';

/// سحب الشاشة للأسفل لإعادة التحميل من المصدر (Supabase أو الوهمي).
/// [onRefresh] يرجع false عند الفشل، فتبقى البيانات السابقة وتظهر رسالة.
/// يعمل مع أي محتوى قابل للتمرير عمودياً (مثل `AppScrollPage`)، أما صفحات
/// التحميل والخطأ فلها زر إعادة المحاولة.
class AppRefreshView extends StatelessWidget {
  const AppRefreshView({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  final Future<bool> Function() onRefresh;
  final Widget child;

  Future<void> _refresh(BuildContext context) async {
    final message = context.l10n.refreshFailed;
    final ok = await onRefresh();
    if (!ok && context.mounted) showAppSnackBar(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return RefreshIndicator(
      color: colors.primary,
      backgroundColor: colors.surface,
      onRefresh: () => _refresh(context),
      child: child,
    );
  }
}
