import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/core/utils/paged_items.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/view/admin_report_chat_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_report_chat_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_report_chat_state.dart';
import 'package:halqa_app/features/sessions/model/chat_message_model.dart';

import '../../helpers/fake_chat_media.dart';
import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

AdminReportChatCubit _cubit(String reportId) => AdminReportChatCubit(
  MockAdminRepository(delay: Duration.zero),
  const FakeChatMedia(),
  reportId,
);

/// محادثة بلاغ طويلة: 70 رسالة، والصفحة التالية تفشل مرة إن طُلب.
class _LongChatRepository extends MockAdminRepository {
  _LongChatRepository() : super(delay: Duration.zero);

  bool failNext = false;

  @override
  Future<PageResult<ChatMessageModel>> fetchReportMessages(
    String reportId,
    String sessionId, {
    int offset = 0,
    int limit = ChatMessageModel.pageSize,
  }) async {
    if (failNext) {
      failNext = false;
      throw Exception('offline');
    }
    final start = DateTime(2027);
    return PageResult.slice(
      [
        for (var i = 0; i < 70; i++)
          ChatMessageModel(
            id: 'm$i',
            sender: i.isEven ? ChatSender.me : ChatSender.peer,
            kind: ChatMessageKind.text,
            sentAt: start.add(Duration(minutes: i)),
            text: 'رسالة $i',
          ),
      ],
      offset,
      limit,
    );
  }
}

void main() {
  test('بلاغ بجلسة واحدة: تُختار وتظهر رسائلها، وصاحب البلاغ «me»', () async {
    final chat = _cubit('report-1');
    await chat.load();
    expect(chat.state.status, LoadStatus.success);
    expect(chat.state.chats!.sessions, hasLength(1));
    expect(chat.state.selectedId, 'chat-1');
    expect(chat.state.messagesStatus, LoadStatus.success);
    expect(chat.state.messages.first.sender, ChatSender.me);
    await chat.close();
  });

  test('بلاغ بجلستين: الأحدث أولاً ويمكن اختيار الأخرى', () async {
    final chat = _cubit('report-2');
    await chat.load();
    expect(chat.state.selectedId, 'chat-2');
    await chat.select('chat-3');
    expect(chat.state.selectedId, 'chat-3');
    expect(chat.state.messages, hasLength(1));
    await chat.close();
  });

  test('بلاغ بلا محادثات', () async {
    final chat = _cubit('report-3');
    await chat.load();
    expect(chat.state.status, LoadStatus.success);
    expect(chat.state.chats!.sessions, isEmpty);
    await chat.close();
  });

  test('ملف بلا مسار يظهر «تعذّر فتح الملف»', () async {
    final chat = _cubit('report-1');
    await chat.openFile(const ChatAttachmentModel(name: 'a.pdf', sizeBytes: 1));
    expect(chat.state.notice, AdminChatNotice.fileUnavailable);
    expect(chat.state.noticeCount, 1);
    await chat.close();
  });

  test('المحادثة الطويلة تفتح على أول 50 رسالة، والتالية تُضاف بعدها', () async {
    final repository = _LongChatRepository();
    final chat = AdminReportChatCubit(
      repository,
      const FakeChatMedia(),
      'report-1',
    );
    await chat.load();
    expect(chat.state.messages, hasLength(ChatMessageModel.pageSize));
    expect(chat.state.messages.first.id, 'm0');
    expect(chat.state.page.hasMore, isTrue);

    // الفشل يوقف التحميل التلقائي حتى «إعادة المحاولة».
    repository.failNext = true;
    await chat.loadMore();
    expect(chat.state.page.failedMore, isTrue);
    await chat.loadMore();
    expect(chat.state.messages, hasLength(ChatMessageModel.pageSize));

    await chat.retryMore();
    expect(chat.state.messages, hasLength(70));
    expect(chat.state.messages.last.id, 'm69');
    expect(chat.state.page.hasMore, isFalse);
    await chat.close();
  });

  testResponsive(
    'admin report chat long',
    () => RepositoryProvider<AdminRepository>.value(
      value: _LongChatRepository(),
      child: const AdminReportChatScreen(reportId: 'report-1'),
    ),
  );

  test('فشل التحميل', () async {
    final chat = AdminReportChatCubit(
      FailingAdminRepository(),
      const FakeChatMedia(),
      'report-1',
    );
    await chat.load();
    expect(chat.state.status, LoadStatus.failure);
    await chat.close();
  });

  testResponsive(
    'admin report chat',
    () => const AdminReportChatScreen(reportId: 'report-1'),
  );

  testResponsive(
    'admin report chat two sessions',
    () => const AdminReportChatScreen(reportId: 'report-2'),
    interact: (tester) async {
      // الجلسة الملغاة (الثانية) بوسم «ملغاة».
      await tester.tap(find.textContaining(RegExp('ملغاة|Cancelled')));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.scrollUntilVisible(find.textContaining('متى نبدأ؟'), 100);
      expect(find.textContaining('متى نبدأ؟'), findsOneWidget);
    },
  );

  testResponsive(
    'admin report chat empty',
    () => const AdminReportChatScreen(reportId: 'report-3'),
  );

  testResponsive(
    'admin report chat error',
    () => RepositoryProvider<AdminRepository>.value(
      value: FailingAdminRepository(),
      child: const AdminReportChatScreen(reportId: 'report-1'),
    ),
  );
}
