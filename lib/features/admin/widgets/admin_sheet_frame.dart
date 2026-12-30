import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../matching/widgets/match_sheet_header.dart';

/// يفتح لوحة سفلية للمدير فوق شريط التنقل، وترتفع مع لوحة المفاتيح.
Future<T?> showAdminSheet<T>(BuildContext context, WidgetBuilder builder) =>
    showModalBottomSheet<T>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: builder,
    );

/// إطار لوحات المدير: العنوان وزر الإغلاق، ثم الحقول والزر.
class AdminSheetFrame extends StatelessWidget {
  const AdminSheetFrame({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final margin = context.pageMargin;
    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.fromSTEB(
        margin,
        0,
        margin,
        AppSpacing.xl + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          MatchSheetHeader(
            title: title,
            trailing: AppIconCircleButton(
              icon: Icons.close,
              tooltip: context.l10n.skillSubjectSheetClose,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}
