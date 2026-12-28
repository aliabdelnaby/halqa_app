import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../data/help_repository.dart';
import '../model/help_faq.dart';
import '../viewmodel/help_cubit.dart';
import '../widgets/help_content.dart';

/// المساعدة والأمان: مركز المساعدة (الأسئلة الشائعة)، والإبلاغ والدعم،
/// والميثاق والسياسة. فوق شريط التنقل كما في التصميم.
class HelpSafetyScreen extends StatelessWidget {
  const HelpSafetyScreen({
    super.key,
    required this.gender,
    this.initialTab = HelpTab.center,
  });

  /// التبويب المفتوح أولاً (مثل «الإبلاغ والدعم» من تعديل الملف).
  final HelpTab initialTab;

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (context) =>
          HelpCubit(context.read<HelpRepository>(), initialTab: initialTab)
            ..load(),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: l10n.helpTitle,
              onBack: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.accountSettings),
              // Flexible حتى يلتفّ الوسم بدل التجاوز في الشاشات الضيقة.
              trailing: Flexible(
                child: AppStatusChip(
                  label: l10n.helpSafetyBadge,
                  tone: AppChipTone.success,
                ),
              ),
            ),
            Expanded(
              child: AppRefreshView(
                onRefresh: () => context.read<HelpCubit>().load(quiet: true),
                child: HelpContent(gender: gender),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
