import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/paged_items.dart';
import 'app_load_more_footer.dart';
import 'app_load_more_listener.dart';

/// مثل `AppScrollPage` لقائمة طويلة على صفحات: [header] ثم العناصر تُبنى
/// عند ظهورها فقط، والصفحة التالية تُطلب قرب النهاية ([onLoadMore]).
/// [empty] يظهر إن لم يكن في القائمة شيء بعد آخر صفحة.
class AppPagedScrollPage<T> extends StatelessWidget {
  const AppPagedScrollPage({
    super.key,
    this.header = const [],
    required this.page,
    required this.itemBuilder,
    required this.onLoadMore,
    this.empty,
    this.spacing = AppSpacing.lg,
  });

  final List<Widget> header;
  final PagedItems<T> page;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final VoidCallback onLoadMore;
  final Widget? empty;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final items = page.items;
    final showEmpty = items.isEmpty && !page.hasMore && empty != null;
    final showFooter = page.hasMore || page.failedMore;
    final count =
        header.length + (showEmpty ? 1 : items.length) + (showFooter ? 1 : 0);
    return AppLoadMoreListener(
      canLoadMore: page.canLoadMore,
      onLoadMore: onLoadMore,
      builder: (context, controller) => LayoutBuilder(
        builder: (context, box) {
          // العرض الأقصى نفسه في AppScrollPage، بهامش يملأ الباقي.
          final side = math.max(
            context.pageMargin,
            (box.maxWidth - AppBreakpoints.narrowContent) / 2,
          );
          return CustomScrollView(
            controller: controller,
            // قابل للسحب دائماً حتى لو قصر المحتوى، ليعمل السحب للتحديث.
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  side,
                  AppSpacing.xl,
                  side,
                  AppSizes.navCenterLift + AppSpacing.xl,
                ),
                sliver: SliverList.separated(
                  itemCount: count,
                  separatorBuilder: (_, _) => SizedBox(height: spacing),
                  itemBuilder: (context, i) {
                    if (i < header.length) return header[i];
                    final index = i - header.length;
                    if (showEmpty) return empty!;
                    if (index < items.length) {
                      return itemBuilder(context, items[index]);
                    }
                    return AppLoadMoreFooter(
                      failed: page.failedMore,
                      onRetry: onLoadMore,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
