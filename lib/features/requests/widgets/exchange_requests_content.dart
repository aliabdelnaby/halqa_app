import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_section_header.dart';
import '../../auth/model/registration_model.dart';
import '../model/exchange_request_item_model.dart';
import '../model/exchange_request_model.dart';
import '../viewmodel/exchange_requests_state.dart';
import 'exchange_request_card.dart';

/// محتوى التبويب المختار: تنبيه القواعد، ثم بطاقات الطلبات.
class ExchangeRequestsContent extends StatelessWidget {
  const ExchangeRequestsContent({
    super.key,
    required this.state,
    required this.gender,
    required this.onAccept,
    required this.onReject,
    required this.onCancel,
    required this.onViewSessions,
  });

  final ExchangeRequestsState state;
  final StudentGender gender;
  final ValueChanged<String> onAccept;
  final ValueChanged<String> onReject;
  final ValueChanged<String> onCancel;
  final VoidCallback onViewSessions;

  /// في الواردة يبرز الأحدث، وفي المرسلة يبرز المقبول.
  bool _isHighlighted(ExchangeRequestItemModel request, int index) =>
      request.isIncoming
      ? index == 0
      : request.status == RequestStatus.accepted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final incoming = state.tab == RequestsTab.incoming;
    final requests = state.visible;
    return AppScrollPage(
      children: [
        AppNoteCard(
          icon: Icons.verified_user_outlined,
          text: l10n.requestsFreeNote(ExchangeRequestModel.sessionMinutes),
        ),
        if (!incoming)
          AppSectionHeader(
            title: l10n.sentRequestsTitle,
            subtitle: l10n.sentRequestsSubtitle(gender.name),
          ),
        if (requests.isEmpty)
          AppNoResults(
            icon: Icons.inbox_outlined,
            message: incoming
                ? l10n.requestsEmptyIncoming
                : l10n.requestsEmptySent(gender.name),
          ),
        for (final (i, request) in requests.indexed)
          ExchangeRequestCard(
            key: ValueKey(request.id),
            request: request,
            gender: gender,
            highlighted: _isHighlighted(request, i),
            isBusy: state.busyRequestId == request.id,
            onAccept: () => onAccept(request.id),
            onReject: () => onReject(request.id),
            onCancel: () => onCancel(request.id),
            onViewSessions: onViewSessions,
          ),
      ],
    );
  }
}
