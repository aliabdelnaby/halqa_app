import 'dart:math' as math;

import 'package:equatable/equatable.dart';

/// صفحة واحدة من قائمة طويلة كما يرجعها المستودع، و[hasMore] إن بقي بعدها.
class PageResult<T> {
  const PageResult(this.items, {required this.hasMore});

  /// عدد العناصر في الصفحة الواحدة.
  static const int size = 20;

  /// أكبر طلب واحد، وهو حد `page_limit` على الخادم ناقص العنصر الزائد.
  static const int maxReload = 100;

  /// [rows] طُلبت بعنصر زائد عن [limit]: وجوده يعني أن بعدها صفحة أخرى.
  factory PageResult.fromRows(List<T> rows, int limit) =>
      PageResult(rows.take(limit).toList(), hasMore: rows.length > limit);

  /// للمستودعات الوهمية التي تملك القائمة كلها.
  factory PageResult.slice(List<T> all, int offset, int limit) => PageResult(
    all.skip(offset).take(limit).toList(),
    hasMore: all.length > offset + limit,
  );

  final List<T> items;
  final bool hasMore;
}

/// ما حُمِّل من قائمة على صفحات، وحال تحميل الصفحة التالية.
class PagedItems<T> extends Equatable {
  const PagedItems({
    this.items = const [],
    this.hasMore = false,
    this.loadingMore = false,
    this.failedMore = false,
  });

  /// قائمة تُحمَّل صفحتها الأولى الآن (مثل تبديل تبويب فرعي): تبقى الصفحة
  /// ظاهرة ويظهر مؤشر التحميل مكان العناصر.
  const PagedItems.loading()
    : items = const [],
      hasMore = true,
      loadingMore = true,
      failedMore = false;

  factory PagedItems.of(PageResult<T> page) =>
      PagedItems(items: page.items, hasMore: page.hasMore);

  final List<T> items;
  final bool hasMore;
  final bool loadingMore;

  /// فشلت الصفحة التالية: يظهر «إعادة المحاولة» بدل التحميل التلقائي حتى لا
  /// يتكرر الطلب بلا توقف.
  final bool failedMore;

  bool get canLoadMore => hasMore && !loadingMore && !failedMore;

  /// إعادة التحميل بهدوء بعد إجراء أو سحب تُبقي ما حُمِّل (حتى
  /// [PageResult.maxReload])، فلا يرجع المدير لأول القائمة.
  int get reloadLimit =>
      math.min(math.max(PageResult.size, items.length), PageResult.maxReload);

  PagedItems<T> get startedMore =>
      PagedItems(items: items, hasMore: hasMore, loadingMore: true);

  PagedItems<T> get failed =>
      PagedItems(items: items, hasMore: hasMore, failedMore: true);

  /// [keyOf] يمنع التكرار إن أُضيف عنصر جديد في الأول بين صفحتين فانزاحت
  /// القائمة.
  PagedItems<T> appended(PageResult<T> page, Object Function(T) keyOf) {
    final seen = {for (final item in items) keyOf(item)};
    return PagedItems(
      items: [
        ...items,
        for (final item in page.items)
          if (!seen.contains(keyOf(item))) item,
      ],
      hasMore: page.hasMore,
    );
  }

  PagedItems<T> withItems(List<T> items) => PagedItems(
    items: items,
    hasMore: hasMore,
    loadingMore: loadingMore,
    failedMore: failedMore,
  );

  @override
  List<Object?> get props => [items, hasMore, loadingMore, failedMore];
}
