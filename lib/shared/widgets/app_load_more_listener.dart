import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';

/// يطلب الصفحة التالية حين يقترب التمرير من آخر القائمة ([onLoadMore])،
/// وكذلك إن كانت القائمة أقصر من الشاشة (تابلت أو خط صغير) فلا تمرير أصلاً.
/// [builder] يبني القائمة بالـ controller الذي يراقبه. في القائمة المعكوسة
/// (الشات) «الآخر» هو الأعلى، أي الأقدم.
class AppLoadMoreListener extends StatefulWidget {
  const AppLoadMoreListener({
    super.key,
    required this.canLoadMore,
    required this.onLoadMore,
    required this.builder,
  });

  final bool canLoadMore;
  final VoidCallback onLoadMore;
  final Widget Function(BuildContext context, ScrollController controller)
  builder;

  @override
  State<AppLoadMoreListener> createState() => _AppLoadMoreListenerState();
}

class _AppLoadMoreListenerState extends State<AppLoadMoreListener> {
  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_check);
  }

  void _check() {
    if (!widget.canLoadMore || !_controller.hasClients) return;
    final position = _controller.position;
    if (!position.hasContentDimensions) return;
    if (position.extentAfter < AppSizes.loadMoreExtent) widget.onLoadMore();
  }

  @override
  Widget build(BuildContext context) {
    // بعد كل بناء: قائمة قصيرة لا يحرّكها التمرير فتُفحص هنا. والـ Cubit
    // يتجاهل الطلب المكرر وهو يحمّل.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _check();
    });
    return widget.builder(context, _controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
