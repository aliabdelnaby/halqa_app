import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/exchange_rules_list.dart';
import 'request_section_card.dart';

/// «تفاصيل التبادل»: القواعد الثابتة للتبادل.
class ExchangeDetailsCard extends StatelessWidget {
  const ExchangeDetailsCard({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    return RequestSectionCard(
      title: context.l10n.exchangeDetailsTitle,
      child: ExchangeRulesList(gender: gender),
    );
  }
}
