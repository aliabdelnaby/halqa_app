import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/main_shell.dart';
import 'package:halqa_app/core/utils/l10n_extension.dart';
import 'package:halqa_app/features/home/view/home_screen.dart';
import 'package:halqa_app/features/matching/view/matches_screen.dart';
import 'package:halqa_app/features/matching/view/student_public_profile_screen.dart';
import 'package:halqa_app/features/matching/widgets/exchange_how_card.dart';
import 'package:halqa_app/features/requests/view/exchange_request_screen.dart';
import 'package:halqa_app/features/requests/view/exchange_requests_screen.dart';
import 'package:halqa_app/features/requests/widgets/exchange_request_card.dart';
import 'package:halqa_app/features/sessions/view/sessions_screen.dart';
import 'package:halqa_app/features/sessions/widgets/session_card.dart';
import 'package:halqa_app/features/requests/widgets/exchange_summary_card.dart';
import 'package:halqa_app/features/matching/widgets/match_card.dart';
import 'package:halqa_app/features/matching/widgets/match_choice_pill.dart';
import 'package:halqa_app/features/matching/widgets/match_suggestion_card.dart';
import 'package:halqa_app/shared/widgets/app_segmented_tabs.dart';
import 'package:halqa_app/features/profile/data/profile_repository.dart';
import 'package:halqa_app/features/profile/view/account_screen.dart';
import 'package:halqa_app/features/profile/viewmodel/account_cubit.dart';
import 'package:halqa_app/features/settings/view/account_settings_screen.dart';
import 'package:halqa_app/features/settings/widgets/settings_check_row.dart';
import 'package:halqa_app/features/settings/widgets/delete_account_button.dart';
import 'package:halqa_app/features/sessions/model/session_cancellation_model.dart';
import 'package:halqa_app/shared/widgets/app_danger_text_button.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

import '../../helpers/responsive_test_helper.dart';

/// التبويب داخل إطار يشبه هيكل التطبيق: حساب الطالب فوقه، والشريط تحته.
class _TabFrame extends StatelessWidget {
  const _TabFrame({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        AccountCubit(context.read<ProfileRepository>())..load(),
    child: Scaffold(
      body: child,
      bottomNavigationBar: AppBottomNavBar(
        destinations: MainShell.destinations(context.l10n),
        selectedIndex: index,
        onSelected: (_) {},
      ),
    ),
  );
}

/// يمرّر للعنصر حتى يظهر (التحقق من التجاوز يشمل أسفل الصفحة).
Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
}

/// يختار تبويباً من AppSegmentedTabs بترتيبه.
Future<void> _tapTab(WidgetTester tester, int index) async {
  await tester.tap(
    find
        .descendant(
          of: find.byType(AppSegmentedTabs),
          matching: find.byType(InkWell),
        )
        .at(index),
  );
  await tester.pump();
}

void main() {
  testResponsive(
    'home',
    () => const _TabFrame(index: 0, child: HomeScreen()),
    interact: (tester) =>
        _scrollTo(tester, find.byType(MatchSuggestionCard).last),
  );

  testResponsive(
    'smart matches',
    () => const _TabFrame(index: 2, child: MatchesScreen()),
    interact: (tester) => _scrollTo(tester, find.byType(MatchCard).last),
  );

  testResponsive(
    'smart matches one-way',
    () => const _TabFrame(index: 2, child: MatchesScreen()),
    interact: (tester) async {
      await tester.tap(find.byType(MatchChoicePill).at(2));
      await tester.pump();
      await _scrollTo(tester, find.byType(MatchCard).last);
    },
  );

  testResponsive(
    'student public profile',
    () => const _TabFrame(
      index: 2,
      child: StudentPublicProfileScreen(studentId: 'mock-2'),
    ),
    interact: (tester) async {
      await _scrollTo(tester, find.byType(ExchangeHowCard));
      await _scrollTo(tester, find.byType(AppPrimaryButton));
    },
  );

  testResponsive(
    'exchange request',
    () => const _TabFrame(
      index: 2,
      child: ExchangeRequestScreen(peerId: 'mock-2'),
    ),
    interact: (tester) async {
      await _scrollTo(tester, find.byType(ExchangeSummaryCard));
      await _scrollTo(tester, find.byType(AppPrimaryButton));
    },
  );

  testResponsive(
    'exchange requests incoming',
    () => const _TabFrame(index: 4, child: ExchangeRequestsScreen()),
    interact: (tester) =>
        _scrollTo(tester, find.byType(ExchangeRequestCard).last),
  );

  testResponsive(
    'exchange requests sent',
    () => const _TabFrame(index: 4, child: ExchangeRequestsScreen()),
    interact: (tester) async {
      await _tapTab(tester, 1);
      await _scrollTo(tester, find.byType(ExchangeRequestCard).last);
    },
  );

  testResponsive(
    'exchange requests cancel dialog',
    () => const _TabFrame(index: 4, child: ExchangeRequestsScreen()),
    interact: (tester) async {
      await _tapTab(tester, 1);
      final cancel = find.byType(AppDangerTextButton).first;
      await _scrollTo(tester, cancel);
      await tester.tap(cancel);
      await tester.pumpAndSettle();
    },
  );

  testResponsive(
    'sessions upcoming',
    () => const _TabFrame(index: 4, child: SessionsScreen()),
    interact: (tester) => _scrollTo(tester, find.byType(SessionCard).last),
  );

  testResponsive(
    'sessions cancel sheet',
    () => const _TabFrame(index: 4, child: SessionsScreen()),
    interact: (tester) async {
      final cancel = find.byType(AppDangerTextButton).first;
      await _scrollTo(tester, cancel);
      await tester.tap(cancel);
      await tester.pumpAndSettle();
      // «سبب آخر» يُظهر حقل النص.
      await tester.tap(find.byType(RadioListTile<SessionCancelReason>).last);
      await tester.pumpAndSettle();
    },
  );

  testResponsive(
    'sessions past',
    () => const _TabFrame(index: 4, child: SessionsScreen()),
    interact: (tester) async {
      await _tapTab(tester, 1);
      await _scrollTo(tester, find.byType(SessionCard).last);
    },
  );

  testResponsive(
    'account',
    () => const _TabFrame(index: 4, child: AccountScreen()),
    interact: (tester) => _scrollTo(tester, find.byIcon(Icons.lock_person)),
  );

  testResponsive(
    'account settings',
    () => const _TabFrame(index: 4, child: AccountSettingsScreen()),
    interact: (tester) async {
      // إيقاف خيار أولاً.
      final row = find.byType(SettingsCheckRow).first;
      await _scrollTo(tester, row);
      await tester.tap(row);
      // الحفظ الوهمي يمرّ بمؤقت، فننتظره حتى لا يبقى معلّقاً بعد الاختبار.
      await tester.pump(const Duration(milliseconds: 100));
      // النزول لآخر الصفحة ثم فتح تأكيد الحذف للتحقق من تجاوبه.
      await _scrollTo(tester, find.byType(DeleteAccountButton));
      await tester.tap(find.byType(DeleteAccountButton));
      await tester.pumpAndSettle();
    },
  );
}
