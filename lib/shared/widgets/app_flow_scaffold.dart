import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_spacing.dart';
import 'app_constrained_content.dart';
import 'app_top_bar.dart';
import 'app_trust_note.dart';

/// هيكل صفحات الخطوات (مثل استعادة الحساب): شريط علوي بعنوان،
/// ومحتوى في منتصف الشاشة قابل للتمرير، وملاحظة صغيرة اختيارية في الأسفل.
class AppFlowScaffold extends StatelessWidget {
  const AppFlowScaffold({
    super.key,
    required this.title,
    this.footerNote,
    required this.child,
    this.onBack,
  });

  final String title;
  final String? footerNote;
  final Widget child;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final margin = EdgeInsets.symmetric(horizontal: context.pageMargin);
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(title: title, onBack: onBack),
          Expanded(
            child: SafeArea(
              top: false,
              child: AppConstrainedContent(
                child: Column(
                  children: [
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: margin.copyWith(
                            top: AppSpacing.lg,
                            bottom: AppSpacing.lg,
                          ),
                          child: child,
                        ),
                      ),
                    ),
                    if (footerNote case final note?)
                      Padding(
                        padding: margin.copyWith(bottom: AppSpacing.lg),
                        child: AppTrustNote(text: note, showIcon: false),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
