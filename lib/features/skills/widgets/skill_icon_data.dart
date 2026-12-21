import 'package:material_ui/material_ui.dart';

/// يحوّل مفتاح الأيقونة القادم من البيانات إلى أيقونة Material.
/// المفتاح غير المعروف يأخذ أيقونة عامة بدل أن يفشل.
IconData skillIconData(String key) => switch (key) {
  'code' => Icons.code,
  'palette' => Icons.palette,
  'translate' => Icons.translate,
  'calculate' => Icons.calculate,
  'brush' => Icons.brush,
  'study' => Icons.menu_book,
  'video' => Icons.movie_edit,
  'groups' => Icons.groups,
  'terminal' => Icons.terminal,
  'design' => Icons.design_services,
  'speaking' => Icons.record_voice_over,
  'draw' => Icons.draw,
  'slideshow' => Icons.slideshow,
  'science' => Icons.science,
  'camera' => Icons.photo_camera,
  'robot' => Icons.smart_toy,
  'campaign' => Icons.campaign,
  _ => Icons.lightbulb,
};
