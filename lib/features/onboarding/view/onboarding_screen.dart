import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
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
  late final _cubit = OnboardingCubit(pageCount: 3);

  @override
  void dispose() {
    _controller.dispose();
    _cubit.close();
    super.dispose();
  }

  void _next() {
    if (_cubit.isLastPage) return _finish();
    _controller.nextPage(duration: _pageDuration, curve: Curves.easeInOut);
  }

  // TODO(auth): شاشات التسجيل والدخول لم تُبنَ بعد، مؤقتاً نفتح صفحة التجربة.
  void _finish() => context.go(AppRoutes.preview);
  void _login() => context.go(AppRoutes.preview);

  @override
  Widget build(BuildContext context) {
    final pages = onboardingPages(context.l10n);
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.pageMargin,
                    AppSpacing.lg, AppSpacing.pageMargin, 0),
                child: OnboardingHeader(onSkip: _finish),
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
                padding: const EdgeInsets.fromLTRB(AppSpacing.pageMargin, 0,
                    AppSpacing.pageMargin, AppSpacing.lg),
                child: BlocBuilder<OnboardingCubit, int>(
                  builder: (context, _) => OnboardingActions(
                    isLastPage: _cubit.isLastPage,
                    onNext: _next,
                    onLogin: _login,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
