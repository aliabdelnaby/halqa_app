import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/theme/app_colors.dart';
import 'package:halqa_app/core/theme/app_extra_colors.dart';
import 'package:halqa_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('الداكن بقيم الباليت المعتمدة', () {
    final theme = AppTheme.dark();
    expect(theme.brightness, Brightness.dark);
    expect(theme.colorScheme.surface, AppDarkColors.surface);
    expect(theme.colorScheme.primary, AppDarkColors.primary);
    // البطاقات أفتح من الخلفية كما في معاينة المكونات.
    expect(
      theme.colorScheme.surfaceContainerLowest.computeLuminance(),
      greaterThan(theme.colorScheme.surface.computeLuminance()),
    );
  });

  test('النص فوق تدرّج الهوية أبيض في الوضعين', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      final extra = theme.extension<AppExtraColors>()!;
      expect(extra.onBrandGradient, AppColors.onPrimary);
    }
  });
}
