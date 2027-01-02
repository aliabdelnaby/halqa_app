// أداة لتوليد أيقونات التطبيق (PNG) لأندرويد القديم وiOS من شعار حلقة.
// ليست اختباراً حقيقياً، نشغّلها يدوياً عند تغيّر الشعار فقط:
//   flutter test tool/generate_app_icons_test.dart
// ثم نزيل قناة الشفافية من أيقونات iOS (انظر tool/flatten_ios_icons.ps1).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

// الشعار مبني على مربع 80×80 بزاوية 24 (كما في Figma).
const double _box = 80;
const double _radius = 24;

void main() {
  testWidgets('توليد أيقونات التطبيق', (tester) async {
    await tester.runAsync(() async {
      final svg = File('assets/images/halqa_logo_mark.svg').readAsStringSync();
      final mark = await vg.loadPicture(SvgStringLoader(svg), null);

      // iOS: مربع كامل بلا زوايا، والنظام يقص الزوايا بنفسه.
      const ios = 'ios/Runner/Assets.xcassets/AppIcon.appiconset';
      const iosIcons = {
        '20x20@1x': 20, '20x20@2x': 40, '20x20@3x': 60,
        '29x29@1x': 29, '29x29@2x': 58, '29x29@3x': 87,
        '40x40@1x': 40, '40x40@2x': 80, '40x40@3x': 120,
        '60x60@2x': 120, '60x60@3x': 180,
        '76x76@1x': 76, '76x76@2x': 152,
        '83.5x83.5@2x': 167, '1024x1024@1x': 1024,
      };
      for (final e in iosIcons.entries) {
        await _write('$ios/Icon-App-${e.key}.png', e.value, mark, rounded: false);
      }

      // أندرويد 7 وما قبله: المربع بزاويته على خلفية شفافة.
      // (أندرويد 8+ يستخدم الأيقونة المتكيفة في mipmap-anydpi-v26).
      const android = {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192};
      for (final e in android.entries) {
        await _write('android/app/src/main/res/mipmap-${e.key}/ic_launcher.png',
            e.value, mark, rounded: true);
      }

      // شاشة التحميل الأصلية في iOS: المربع بزاويته كاملاً على خلفية شفافة
      // بمقاس 128 نقطة كشاشة البداية، والخلفية لون LaunchBackground.
      const launch = 'ios/Runner/Assets.xcassets/LaunchImage.imageset';
      const launchImages = {'': 128, '@2x': 256, '@3x': 384};
      for (final e in launchImages.entries) {
        await _write('$launch/LaunchImage${e.key}.png', e.value, mark,
            rounded: true, inset: false);
      }
    });
  });
}

Future<void> _write(String path, int px, PictureInfo mark, {required bool rounded, bool inset = true}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  // الأيقونة المستديرة تأخذ 44 من 48 كما في أيقونات أندرويد القديمة، وشعار
  // شاشة التحميل ([inset] = false) يملأ الصورة.
  final content = rounded && inset ? px * 44 / 48 : px.toDouble();
  canvas.translate((px - content) / 2, (px - content) / 2);
  canvas.scale(content / _box);

  final rect = const Rect.fromLTWH(0, 0, _box, _box);
  final paint = Paint()
    ..shader = ui.Gradient.linear(
      const Offset(_box, 0),
      const Offset(0, _box),
      const [AppColors.purpleDeep, AppColors.teal, AppColors.turquoiseBright],
      const [0, 0.5, 1],
    );
  if (rounded) {
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(_radius)), paint);
  } else {
    canvas.drawRect(rect, paint);
  }
  canvas.drawPicture(mark.picture);

  final image = await recorder.endRecording().toImage(px, px);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  File(path).writeAsBytesSync(bytes!.buffer.asUint8List());
}
