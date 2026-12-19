import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../l10n/app_localizations.dart';
import 'onboarding_page_model.dart';

/// صفحات الترحيب الثلاث كما في التصميم. ترتيب الميزات هو ترتيب القراءة
/// (الأولى على اليمين في العربية).
List<OnboardingPageModel> onboardingPages(AppLocalizations l10n) => [
  OnboardingPageModel(
    image: AppAssets.onboarding1,
    bannerIcon: Icons.auto_awesome,
    banner: l10n.onboarding1Banner,
    eyebrow: l10n.onboarding1Eyebrow,
    title: l10n.onboarding1Title,
    body: l10n.onboarding1Body,
    features: [
      OnboardingFeature(
        icon: Icons.volunteer_activism,
        label: l10n.onboarding1Feature1,
        accent: OnboardingAccent.secondary,
      ),
      OnboardingFeature(
        icon: Icons.menu_book,
        label: l10n.onboarding1Feature2,
        accent: OnboardingAccent.primary,
      ),
      OnboardingFeature(
        icon: Icons.verified_user,
        label: l10n.onboarding1Feature3,
        accent: OnboardingAccent.secondary,
      ),
    ],
  ),
  OnboardingPageModel(
    image: AppAssets.onboarding2,
    bannerIcon: Icons.auto_awesome,
    banner: l10n.onboarding2Banner,
    eyebrow: l10n.onboarding2Eyebrow,
    title: l10n.onboarding2Title,
    body: l10n.onboarding2Body,
    features: [
      OnboardingFeature(
        icon: Icons.code,
        label: l10n.onboarding2Feature1,
        accent: OnboardingAccent.secondary,
      ),
      OnboardingFeature(
        icon: Icons.palette,
        label: l10n.onboarding2Feature2,
        accent: OnboardingAccent.primary,
      ),
      OnboardingFeature(
        icon: Icons.science,
        label: l10n.onboarding2Feature3,
        accent: OnboardingAccent.secondary,
      ),
    ],
  ),
  OnboardingPageModel(
    image: AppAssets.onboarding3,
    bannerIcon: Icons.shield,
    banner: l10n.onboarding3Banner,
    eyebrow: l10n.onboarding3Eyebrow,
    title: l10n.onboarding3Title,
    body: l10n.onboarding3Body,
    features: [
      OnboardingFeature(
        icon: Icons.group,
        label: l10n.onboarding3Feature1,
        accent: OnboardingAccent.secondary,
      ),
      OnboardingFeature(
        icon: Icons.watch_later,
        label: l10n.onboarding3Feature2,
        accent: OnboardingAccent.primary,
      ),
      OnboardingFeature(
        icon: Icons.verified_user,
        label: l10n.onboarding3Feature3,
        accent: OnboardingAccent.secondary,
      ),
    ],
  ),
];
