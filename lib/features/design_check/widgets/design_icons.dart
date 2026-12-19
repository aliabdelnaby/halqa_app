import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// أيقونات Material المقابلة لأيقونات Figma (مطابقة بصرية من شاشة «حسابي»).
class DesignIcons extends StatelessWidget {
  const DesignIcons({super.key});

  static const List<IconData> _icons = [
    Icons.home_outlined, Icons.psychology_outlined, Icons.auto_awesome,
    Icons.emoji_events_outlined, Icons.person, Icons.notifications,
    Icons.verified, Icons.schedule, Icons.settings, Icons.support_agent,
    // ينعكس تلقائياً في العربية.
    Icons.arrow_forward,
  ];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Wrap(
      spacing: AppSpacing.lg,
      runSpacing: AppSpacing.lg,
      children: [
        for (final icon in _icons)
          Icon(icon, size: AppSizes.iconLg, color: color),
      ],
    );
  }
}
