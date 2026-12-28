import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/sessions/view/session_chat_screen.dart';
import 'package:halqa_app/features/sessions/widgets/chat_bottom_bar.dart';
import 'package:halqa_app/features/sessions/widgets/chat_message_bubble.dart';
import 'package:halqa_app/features/sessions/widgets/chat_recording_bar.dart';
import 'package:halqa_app/features/sessions/widgets/chat_upcoming_banner.dart';

import '../../helpers/responsive_test_helper.dart';

void main() {
  Widget chat(String id) =>
      SessionChatScreen(sessionId: id, gender: StudentGender.male);

  // الجلسة الجارية: الأهداف والرسائل بأنواعها و«إنهاء الجلسة».
  testResponsive(
    'session chat live',
    () => chat('session-live'),
    interact: (tester) async {
      expect(find.byType(ChatMessageBubble), findsWidgets);
      expect(find.byType(OutlinedButton), findsOneWidget);
    },
  );

  // قبل الموعد: الشريط التركوازي، بلا زر إنهاء.
  testResponsive(
    'session chat upcoming',
    () => chat('session-1'),
    interact: (tester) async {
      expect(find.byType(ChatUpcomingBanner), findsOneWidget);
      expect(find.byType(OutlinedButton), findsNothing);
    },
  );

  // بعد 24 ساعة: للقراءة فقط بلا حقل رسالة.
  testResponsive(
    'session chat closed',
    () => chat('session-3'),
    interact: (tester) async {
      expect(find.byType(TextField), findsNothing);
      expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    },
  );

  // لوحة المرفق.
  testResponsive(
    'session chat attachment sheet',
    () => chat('session-live'),
    interact: (tester) async {
      await tester.tap(find.byIcon(Icons.attach_file));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byIcon(Icons.photo_camera_outlined), findsOneWidget);
    },
  );

  // التسجيل: شريط الحذف والمدة والإرسال.
  testResponsive(
    'session chat recording',
    () => chat('session-live'),
    interact: (tester) async {
      await tester.tap(find.byIcon(Icons.mic));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ChatRecordingBar), findsOneWidget);
      // الإلغاء يعيد حقل الرسالة.
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pump();
      expect(
        find.descendant(
          of: find.byType(ChatBottomBar),
          matching: find.byType(TextField),
        ),
        findsOneWidget,
      );
    },
  );

  // «إنهاء الجلسة» يسأل أولاً.
  testResponsive(
    'session chat end dialog',
    () => chat('session-live'),
    interact: (tester) async {
      await tester.tap(find.byType(OutlinedButton));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(Dialog), findsOneWidget);
    },
  );
}
