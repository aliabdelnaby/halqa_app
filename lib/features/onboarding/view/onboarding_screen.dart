import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../data/onboarding_repository.dart';
import '../model/onboarding_pages.dart';
import '../viewmodel/onboarding_cubit.dart';
import '../widgets/onboarding_actions.dart';
import '../widgets/onboarding_header.dart';
import '../widgets/onboarding_page.dart';

/// صفحات الترحيب الثلاث (ST-01A/B/C): الرأس والأزرار ثابتان، والمحتوى يُسحب.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _pageDuration = Duration(milliseconds: 350);

  final _controller = PageController();
  late final _cubit = OnboardingCubit(
    context.read<OnboardingRepository>(),
    pageCount: 3,
  );

  @override
  void dispose() {
    _controller.dispose();
    _cubit.close();
    super.dispose();
  }

  void _next() {
    if (_cubit.isLastPage) return _leave(AppRoutes.authGateway);
    _controller.nextPage(duration: _pageDuration, curve: Curves.easeInOut);
  }

  /// الخروج من الترحيب نهائي: نحفظ المشاهدة، وgo يستبدل المكدّس فلا رجوع.
  /// لا ننتظر الحفظ لأن shared_preferences تحدّث قيمتها في الذاكرة فوراً.
  void _leave(String route) {
    unawaited(_cubit.complete());
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    final pages = onboardingPages(context.l10n);
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        body: SafeArea(
          // على التابلت تبقى الصفحة بعرض الهاتف تقريباً في المنتصف.
          child: AppConstrainedContent(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    context.pageMargin,
                    AppSpacing.lg,
                    context.pageMargin,
                    0,
                  ),
                  child: OnboardingHeader(
                    onSkip: () => _leave(AppRoutes.authGateway),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: pages.length,
                    onPageChanged: _cubit.pageChanged,
                    itemBuilder: (context, i) => OnboardingPage(
                      page: pages[i],
                      pageIndex: i,
                      pageCount: pages.length,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    context.pageMargin,
                    0,
                    context.pageMargin,
                    AppSpacing.lg,
                  ),
                  child: BlocBuilder<OnboardingCubit, int>(
                    builder: (context, _) => OnboardingActions(
                      isLastPage: _cubit.isLastPage,
                      onNext: _next,
                      onLogin: () => _leave(AppRoutes.login),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
