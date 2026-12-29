import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n_extension.dart';

/// التقييم برقم عشري واحد بأرقام اللغة، و«جديد» للطالب الذي لم يُقيَّم بعد
/// بدل «0.0» حتى لا يبدو تقييمه سيئاً.
extension RatingTextX on BuildContext {
  String ratingText(double? rating) => rating == null
      ? l10n.ratingNew
      : NumberFormat(
          '0.0',
          Localizations.localeOf(this).toLanguageTag(),
        ).format(rating);
}
