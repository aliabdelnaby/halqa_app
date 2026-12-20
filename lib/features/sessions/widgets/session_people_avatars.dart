import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_avatar.dart';

/// دائرتا طرفي الجلسة متداخلتين: الطالب الحالي (بنفسجي) ثم زميله (تركوازي).
class SessionPeopleAvatars extends StatelessWidget {
  const SessionPeopleAvatars({
    super.key,
    required this.myName,
    required this.peerName,
  });

  static const double _size = AppSizes.avatarSm;

  // مقدار تداخل الدائرة الثانية فوق الأولى.
  static const double _overlap = _size / 3;

  final String myName;
  final String peerName;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    return ExcludeSemantics(
      child: SizedBox(
        width: _size * 2 - _overlap,
        height: _size,
        child: Stack(
          children: [
            PositionedDirectional(
              start: 0,
              child: _Circle(myName, extra.purpleSoft, colors.primary),
            ),
            PositionedDirectional(
              start: _size - _overlap,
              child: _Circle(peerName, extra.turquoiseSoft, colors.secondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle(this.name, this.background, this.foreground);

  final String name;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SessionPeopleAvatars._size,
      height: SessionPeopleAvatars._size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: background,
        // حدود بلون البطاقة تفصل الدائرتين المتداخلتين.
        border: Border.all(
          color: Theme.of(context).colorScheme.surfaceContainerLowest,
          width: AppSizes.avatarRing,
        ),
      ),
      // FittedBox حتى لا تخرج الحروف من الدائرة مع تكبير الخط.
      child: FittedBox(
        child: Text(
          AppAvatar.initialsOf(name),
          style: AppTextStyles.labelCairo.copyWith(
            fontWeight: FontWeight.w700,
            color: foreground,
          ),
        ),
      ),
    );
  }
}
