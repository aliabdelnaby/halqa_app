import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_spacing.dart';
import 'app_back_header.dart';
import 'app_constrained_content.dart';
import 'app_trust_note.dart';

/// هيكل صفحات الدخول وإنشاء الحساب: رأس بزر الرجوع والهوية،
/// ومحتوى قابل للتمرير في المنتصف، وسطر تعريفي بأيقونة درع في الأسفل.
class AppBrandedPageScaffold extends StatelessWidget {
  const AppBrandedPageScaffold({
    super.key,
    required this.onBack,
    required this.footerNote,
    required this.children,
  });

  final VoidCallback onBack;
  final String footerNote;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final margin = EdgeInsets.symmetric(horizontal: context.pageMargin);
    return Scaffold(
      body: SafeArea(
        child: AppConstrainedContent(
          child: Column(
            children: [
              Padding(
                padding: margin.copyWith(top: AppSpacing.lg),
                child: AppBackHeader(onBack: onBack),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: margin.copyWith(top: AppSpacing.lg),
                    child: Column(spacing: AppSpacing.lg, children: children),
                  ),
                ),
              ),
              Padding(
                padding: margin.copyWith(
                  top: AppSpacing.sm,
                  bottom: AppSpacing.lg,
                ),
                child: AppTrustNote(text: footerNote),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
