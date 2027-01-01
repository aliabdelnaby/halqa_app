import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/paged_items.dart';
import 'package:halqa_app/l10n/app_localizations.dart';
import 'package:halqa_app/shared/widgets/app_paged_scroll_page.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('ar'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

Widget _page(PagedItems<int> page, VoidCallback onLoadMore) => _app(
  AppPagedScrollPage<int>(
    page: page,
    onLoadMore: onLoadMore,
    empty: const Text('empty'),
    itemBuilder: (context, i) => SizedBox(height: 100, child: Text('item $i')),
  ),
);

void main() {
  group('PageResult وPagedItems', () {
    test('العنصر الزائد يعني صفحة أخرى', () {
      final page = PageResult.fromRows(List.generate(21, (i) => i), 20);
      expect(page.items, hasLength(20));
      expect(page.hasMore, isTrue);
      expect(PageResult.fromRows([1, 2], 20).hasMore, isFalse);
    });

    test('الإضافة تتجاهل ما ظهر من قبل', () {
      final first = PagedItems.of(const PageResult([1, 2, 3], hasMore: true));
      final next = first.appended(
        const PageResult([3, 4], hasMore: false),
        (i) => i,
      );
      expect(next.items, [1, 2, 3, 4]);
      expect(next.hasMore, isFalse);
    });

    test('إعادة التحميل تُبقي ما حُمِّل حتى حد الخادم', () {
      expect(const PagedItems<int>().reloadLimit, PageResult.size);
      final many = PagedItems(items: List.generate(150, (i) => i));
      expect(many.reloadLimit, PageResult.maxReload);
    });

    test('الفشل يوقف التحميل التلقائي', () {
      const page = PagedItems<int>(items: [1], hasMore: true);
      expect(page.canLoadMore, isTrue);
      expect(page.startedMore.canLoadMore, isFalse);
      expect(page.failed.canLoadMore, isFalse);
    });
  });

  testWidgets('تُطلب الصفحة التالية عند الاقتراب من النهاية فقط', (
    tester,
  ) async {
    var calls = 0;
    await tester.pumpWidget(
      _page(
        PagedItems(items: List.generate(20, (i) => i), hasMore: true),
        () => calls++,
      ),
    );
    await tester.pump();
    expect(calls, 0);
    // العناصر تُبنى عند ظهورها فقط.
    expect(find.text('item 19'), findsNothing);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await tester.pump();
    expect(calls, greaterThan(0));
  });

  testWidgets('القائمة الأقصر من الشاشة تطلب التالية وحدها', (tester) async {
    var calls = 0;
    await tester.pumpWidget(
      _page(const PagedItems(items: [1], hasMore: true), () => calls++),
    );
    await tester.pump();
    expect(calls, greaterThan(0));
  });

  testWidgets('فشل الصفحة يُظهر «إعادة المحاولة» بدل الطلب التلقائي', (
    tester,
  ) async {
    var calls = 0;
    await tester.pumpWidget(
      _page(
        const PagedItems(items: [1], hasMore: true, failedMore: true),
        () => calls++,
      ),
    );
    await tester.pump();
    expect(calls, 0);
    await tester.tap(find.byIcon(Icons.refresh));
    expect(calls, 1);
  });

  testWidgets('بلا عناصر بعد آخر صفحة تظهر البطاقة الفارغة', (tester) async {
    await tester.pumpWidget(_page(const PagedItems(), () {}));
    expect(find.text('empty'), findsOneWidget);
  });
}
