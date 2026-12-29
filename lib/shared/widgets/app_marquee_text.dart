import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// نص في سطر واحد: إن اتسع له المكان يظهر ثابتاً، وإن لم يتسع يتحرك
/// ببطء حتى آخره ثم يعود لأوله، فيُقرأ كاملاً في رأس ضيّق بدل أن يُقص.
/// يتبع اتجاه اللغة (يكشف آخر الجملة بترتيب قراءتها). ومع «تقليل الحركة»
/// في الجهاز يبقى ثابتاً بنقاط.
class AppMarqueeText extends StatefulWidget {
  const AppMarqueeText(this.text, {super.key, this.style, this.textDirection});

  final String text;
  final TextStyle? style;

  /// اتجاه يخالف اتجاه اللغة لنص بعينه (مثل الشعار اللاتيني في الواجهة العربية).
  final TextDirection? textDirection;

  /// سرعة الحركة (بكسل منطقي في الثانية)، والوقفة في أول النص وآخره.
  static const double speed = 30;
  static const Duration pause = Duration(seconds: 2);

  @override
  State<AppMarqueeText> createState() => _AppMarqueeTextState();
}

class _AppMarqueeTextState extends State<AppMarqueeText> {
  final _controller = ScrollController();
  Timer? _timer;
  bool _running = false;

  @override
  void dispose() {
    _stop();
    _controller.dispose();
    super.dispose();
  }

  void _start() {
    if (_running) return;
    _running = true;
    _timer = Timer(AppMarqueeText.pause, _scroll);
  }

  void _stop() {
    _running = false;
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _scroll() async {
    if (!_running || !_controller.hasClients) return;
    final distance = _controller.position.maxScrollExtent;
    final millis = distance / AppMarqueeText.speed * 1000;
    await _controller.animateTo(
      distance,
      duration: Duration(milliseconds: millis.round().clamp(1, 60000)),
      curve: Curves.linear,
    );
    if (!_running) return;
    // وقفة في آخر النص، ثم رجوع لأوله ووقفة قبل الدورة التالية.
    _timer = Timer(AppMarqueeText.pause, () {
      if (!_running || !_controller.hasClients) return;
      _controller.jumpTo(0);
      _timer = Timer(AppMarqueeText.pause, _scroll);
    });
  }

  bool _overflows(BuildContext context, double maxWidth) {
    final painter = TextPainter(
      text: TextSpan(
        text: widget.text,
        style: DefaultTextStyle.of(context).style.merge(widget.style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width > maxWidth;
  }

  @override
  Widget build(BuildContext context) {
    final direction = widget.textDirection;
    final content = _buildContent();
    return direction == null
        ? content
        : Directionality(textDirection: direction, child: content);
  }

  Widget _buildContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final moving =
            _overflows(context, constraints.maxWidth) &&
            !MediaQuery.disableAnimationsOf(context);
        if (!moving) {
          _stop();
          return Text(
            widget.text,
            style: widget.style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          );
        }
        _start();
        return SingleChildScrollView(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Text(widget.text, style: widget.style, maxLines: 1),
        );
      },
    );
  }
}
