import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/theme/app_theme.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/profile/model/weekly_availability_model.dart';
import 'package:halqa_app/features/requests/widgets/peer_availability_card.dart';
import 'package:halqa_app/l10n/app_localizations.dart';

Widget _app(WeeklyAvailabilityModel availability) => MaterialApp(
  theme: AppTheme.light(),
  locale: const Locale('ar'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(
    body: SingleChildScrollView(
      child: PeerAvailabilityCard(
        availability: availability,
        peerName: 'سعد',
        gender: StudentGender.male,
      ),
    ),
  ),
);

void main() {
  testWidgets('تعرض الأيام التي فيها أوقات فقط، وتحت كل يوم فتراته', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        WeeklyAvailabilityModel({
          const AvailabilitySlot(DateTime.tuesday, AvailabilityPeriod.evening),
          const AvailabilitySlot(
            DateTime.tuesday,
            AvailabilityPeriod.afternoon,
          ),
        }),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('أوقات سعد المتاحة'), findsOneWidget);
    expect(find.text('الثلاثاء'), findsOneWidget);
    expect(find.text('الأحد'), findsNothing);
    expect(find.textContaining('بعد الظهر'), findsOneWidget);
    expect(find.textContaining('المساء'), findsOneWidget);
    expect(find.textContaining('العصر'), findsNothing);
  });

  testWidgets('بلا أوقات: رسالة أن الزميل لم يحددها بعد', (tester) async {
    await tester.pumpWidget(_app(const WeeklyAvailabilityModel()));
    await tester.pumpAndSettle();

    expect(find.textContaining('لم يحدد زميلك أوقاتًا'), findsOneWidget);
  });
}
