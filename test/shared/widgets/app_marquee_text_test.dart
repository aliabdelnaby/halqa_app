import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/shared/widgets/app_marquee_text.dart';
import 'package:material_ui/material_ui.dart';

/// النص في صندوق بعرض [width] واتجاه [direction].
Widget _box(String text, double width, {bool reduceMotion = false}) {
  return MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Directionality(
      textDirection: TextDirection.rtl,
      child: Center(
        child: SizedBox(width: width, child: AppMarqueeText(text)),
      ),
    ),
  );
}

ScrollController _controller(WidgetTester tester) => tester
    .widget<SingleChildScrollView>(find.byType(SingleChildScrollView))
    .controller!;

void main() {
  const longText = 'اسم مستخدم طويل جداً لا يتسع له رأس الشات الضيق أبداً';

  testWidgets('النص القصير ثابت بلا حركة', (tester) async {
    await tester.pumpWidget(_box('قصير', 300));
    expect(find.byType(SingleChildScrollView), findsNothing);
    expect(find.text('قصير'), findsOneWidget);
  });

  testWidgets('النص الطويل يتحرك حتى آخره ثم يعود لأوله', (tester) async {
    await tester.pumpWidget(_box(longText, 60));
    final controller = _controller(tester);
    expect(controller.offset, 0);

    // بعد الوقفة الأولى يبدأ التحرك.
    await tester.pump(AppMarqueeText.pause);
    await tester.pump(const Duration(seconds: 1));
    expect(controller.offset, greaterThan(0));

    // يصل لآخره، ثم يعود لأوله بعد الوقفة.
    await tester.pumpAndSettle();
    expect(controller.offset, controller.position.maxScrollExtent);
    await tester.pump(AppMarqueeText.pause);
    expect(controller.offset, 0);

    // إزالته توقف المؤقتات فلا يبقى شيء معلّق.
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('يلتزم بالاتجاه المحدد للنص اللاتيني في واجهة عربية', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.rtl,
        child: AppMarqueeText('Halqa', textDirection: TextDirection.ltr),
      ),
    );
    final text = find.text('Halqa');
    expect(Directionality.of(tester.element(text)), TextDirection.ltr);
  });

  testWidgets('مع تقليل الحركة يبقى ثابتاً', (tester) async {
    await tester.pumpWidget(_box(longText, 60, reduceMotion: true));
    expect(find.byType(SingleChildScrollView), findsNothing);
  });
}
