import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

/// لون أيقونة الميزة: التصميم يناوب بين التركوازي والبنفسجي.
enum OnboardingAccent { primary, secondary }

/// ميزة صغيرة (أيقونة ونص) تحت صورة الترحيب.
class OnboardingFeature extends Equatable {
  const OnboardingFeature({
    required this.icon,
    required this.label,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final OnboardingAccent accent;

  @override
  List<Object> get props => [icon, label, accent];
}

/// محتوى صفحة ترحيب واحدة. النصوص تأتي مترجمة جاهزة.
class OnboardingPageModel extends Equatable {
  const OnboardingPageModel({
    required this.image,
    required this.bannerIcon,
    required this.banner,
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.features,
  });

  final String image;
  final IconData bannerIcon;
  final String banner;

  /// السطر الصغير فوق العنوان (رقم الصفحة ووصفها).
  final String eyebrow;
  final String title;
  final String body;
  final List<OnboardingFeature> features;

  @override
  List<Object> get props => [
    image,
    bannerIcon,
    banner,
    eyebrow,
    title,
    body,
    features,
  ];
}
