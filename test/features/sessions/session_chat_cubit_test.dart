import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/core/utils/paged_items.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/sessions/data/chat_media.dart';
import 'package:halqa_app/features/sessions/data/mock_session_room_repository.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions.dart';
import 'package:halqa_app/features/sessions/model/chat_message_model.dart';
import 'package:halqa_app/features/sessions/viewmodel/session_chat_cubit.dart';
import 'package:halqa_app/features/sessions/viewmodel/session_chat_state.dart';

import '../../helpers/fake_chat_media.dart';

/// مستودع تصل فيه رسائل الزميل من [peer] كما تصل من Realtime.
class _LiveRoom extends MockSessionRoomRepository {
  _LiveRoom(MockExchangeStore store)
    : super(delay: Duration.zero, store: store);

  final peer = StreamController<ChatMessageModel>.broadcast();

  @override
  Stream<ChatMessageModel> watchMessages(String sessionId) => peer.stream;
}

/// شات طويل: 70 رسالة بأوقات مختلفة، يُقرأ بصفحات الوهمي نفسها.
class _LongRoom extends MockSessionRoomRepository {
  _LongRoom(MockExchangeStore store)
    : super(delay: Duration.zero, store: store);

  final _start = DateTime(2027);

  late final all = [
    for (var i = 0; i < 70; i++)
      ChatMessageModel(
        id: 'm$i',
        sender: i.isEven ? ChatSender.me : ChatSender.peer,
        kind: ChatMessageKind.text,
        sentAt: _start.add(Duration(minutes: i)),
        text: '$i',
      ),
  ];

  @override
  Future<PageResult<ChatMessageModel>> fetchMessages(
    String sessionId, {
    DateTime? before,
    int limit = ChatMessageModel.pageSize,
  }) async {
    final older = [
      for (final m in all)
        if (before == null || m.sentAt.isBefore(before)) m,
    ];
    return PageResult(
      older.skip(older.length > limit ? older.length - limit : 0).toList(),
      hasMore: older.length > limit,
    );
  }
}

void main() {
  late MockExchangeStore store;

  SessionChatCubit cubit({
    String id = mockLiveSessionId,
    ChatMedia media = const FakeChatMedia(),
  }) => SessionChatCubit(
    id,
    MockSessionRoomRepository(delay: Duration.zero, store: store),
    media,
    sessionChanges: store.changes,
  );

  setUp(() => store = MockExchangeStore());

  test('الشات يفتح على آخر 50 رسالة، والأقدم تُضاف فوقها', () async {
    final chat = SessionChatCubit(
      mockLiveSessionId,
      _LongRoom(store),
      const FakeChatMedia(),
      sessionChanges: store.changes,
    );
    await chat.load();
    expect(chat.state.messages, hasLength(ChatMessageModel.pageSize));
    expect(chat.state.messages.first.id, 'm20');
    expect(chat.state.messages.last.id, 'm69');
    expect(chat.state.hasOlder, isTrue);
    await chat.loadOlder();
    expect(chat.state.messages, hasLength(70));
    expect(chat.state.messages.first.id, 'm0');
    expect(chat.state.hasOlder, isFalse);
    expect(chat.state.loadingOlder, isFalse);
    await chat.close();
  });

  test('رسالة الزميل تصل لحظياً بلا تكرار', () async {
    final room = _LiveRoom(store);
    final chat = SessionChatCubit(
      mockLiveSessionId,
      room,
      const FakeChatMedia(),
      sessionChanges: store.changes,
    );
    await chat.load();
    final before = chat.state.messages.length;
    final message = ChatMessageModel(
      id: 'peer-1',
      sender: ChatSender.peer,
      kind: ChatMessageKind.text,
      sentAt: DateTime.now(),
      text: 'أهلاً',
    );
    room.peer
      ..add(message)
      ..add(message);
    await Future<void>.delayed(Duration.zero);
    expect(chat.state.messages, hasLength(before + 1));
    expect(chat.state.messages.last.isMine, isFalse);
    await chat.close();
    await room.peer.close();
  });

  test('يحمّل الجلسة ورسائلها', () async {
    final chat = cubit();
    await chat.load();
    expect(chat.state.status, LoadStatus.success);
    expect(chat.state.session?.id, mockLiveSessionId);
    expect(chat.state.messages, isNotEmpty);
    await chat.close();
  });

  test('النص يُرسل مقصوصاً، والفارغ يُتجاهل', () async {
    final chat = cubit();
    await chat.load();
    final before = chat.state.messages.length;
    await chat.sendText('   ');
    expect(chat.state.messages, hasLength(before));
    await chat.sendText('  مرحبا  ');
    expect(chat.state.messages, hasLength(before + 1));
    expect(chat.state.messages.last.text, 'مرحبا');
    expect(chat.state.messages.last.isMine, isTrue);
    await chat.close();
  });

  test('الرقم والرابط لا يُرسلان ويظهر تنبيه', () async {
    final chat = cubit();
    await chat.load();
    final before = chat.state.messages.length;
    await chat.sendText('رقمي ٠٥٥ ١٢٣ ٤٥٦٧');
    expect(chat.state.messages, hasLength(before));
    expect(chat.state.notice, ChatNotice.contactBlocked);
    expect(chat.acceptsText('instagram.com/ali'), isFalse);
    expect(chat.acceptsText('حل التمرين 3 صفحة 45'), isTrue);
    await chat.close();
  });

  test('الملف الأكبر من 10 ميجا يُرفض بتنبيه', () async {
    final chat = cubit(
      media: const FakeChatMedia(
        pickSizeBytes: ChatAttachmentModel.maxBytes + 1,
      ),
    );
    await chat.load();
    final before = chat.state.messages.length;
    await chat.sendAttachment(AttachmentSource.document);
    expect(chat.state.messages, hasLength(before));
    expect(chat.state.notice, ChatNotice.fileTooLarge);
    await chat.close();
  });

  test('الصورة والملف يُرسلان بنوعهما', () async {
    final chat = cubit();
    await chat.load();
    await chat.sendAttachment(AttachmentSource.gallery);
    expect(chat.state.messages.last.kind, ChatMessageKind.image);
    await chat.sendAttachment(AttachmentSource.document);
    expect(chat.state.messages.last.kind, ChatMessageKind.file);
    await chat.close();
  });

  test('التسجيل ثم الإنهاء يرسل رسالة صوتية', () async {
    final chat = cubit();
    await chat.load();
    await chat.startRecording();
    expect(chat.state.isRecording, isTrue);
    await chat.finishRecording();
    expect(chat.state.isRecording, isFalse);
    expect(chat.state.messages.last.kind, ChatMessageKind.voice);
    await chat.close();
  });

  test('إلغاء التسجيل لا يرسل شيئاً', () async {
    final chat = cubit();
    await chat.load();
    final before = chat.state.messages.length;
    await chat.startRecording();
    await chat.cancelRecording();
    expect(chat.state.isRecording, isFalse);
    expect(chat.state.messages, hasLength(before));
    await chat.close();
  });

  test('رفض المايك يظهر تنبيهاً بلا تسجيل', () async {
    final chat = cubit(media: const FakeChatMedia(micAllowed: false));
    await chat.load();
    await chat.startRecording();
    expect(chat.state.isRecording, isFalse);
    expect(chat.state.notice, ChatNotice.micDenied);
    await chat.close();
  });

  group('فتح الملف', () {
    const onDevice = ChatAttachmentModel(
      name: 'notes.pdf',
      sizeBytes: 2048,
      path: '/tmp/notes.pdf',
    );

    test('يُفتح بلا تنبيه', () async {
      final chat = cubit();
      await chat.openFile(onDevice);
      expect(chat.state.notice, isNull);
      await chat.close();
    });

    test('بلا تطبيق قارئ يظهر تنبيه', () async {
      final chat = cubit(
        media: const FakeChatMedia(openResult: FileOpenResult.noApp),
      );
      await chat.openFile(onDevice);
      expect(chat.state.notice, ChatNotice.noAppToOpen);
      await chat.close();
    });

    test('الملف التجريبي بلا مسار يظهر «تعذّر فتح الملف»', () async {
      final chat = cubit();
      await chat.openFile(
        const ChatAttachmentModel(name: 'mock.pdf', sizeBytes: 10),
      );
      expect(chat.state.notice, ChatNotice.fileUnavailable);
      await chat.close();
    });
  });

  group('قبل فتح الكتابة', () {
    // session-1 بعد أيام، فالكتابة لم تُفتح بعد.
    const early = 'session-1';

    test('رسالتان نصيتان فقط، ثم تنبيه بلا إرسال', () async {
      final chat = cubit(id: early);
      await chat.load();
      expect(chat.state.earlyMessagesLeftAt(DateTime.now()), 2);
      await chat.sendText('أهلاً');
      await chat.sendText('موعدنا مناسب');
      expect(chat.state.earlyMessagesLeftAt(DateTime.now()), 0);
      final sent = chat.state.messages.length;
      await chat.sendText('رسالة ثالثة');
      expect(chat.state.messages, hasLength(sent));
      expect(chat.state.notice, ChatNotice.earlyLimit);
      await chat.close();
    });

    test('المرفق والصوت ممنوعان بتنبيه', () async {
      final chat = cubit(id: early);
      await chat.load();
      await chat.sendAttachment(AttachmentSource.gallery);
      expect(chat.state.notice, ChatNotice.earlyTextOnly);
      await chat.startRecording();
      expect(chat.state.isRecording, isFalse);
      expect(chat.state.messages, isEmpty);
      await chat.close();
    });

    test('الجلسة الجارية بلا حد', () async {
      final chat = cubit();
      await chat.load();
      expect(chat.state.earlyMessagesLeftAt(DateTime.now()), isNull);
      await chat.close();
    });
  });

  test('الشات المغلق يرفض الإرسال', () async {
    final chat = cubit(id: 'session-3');
    await chat.load();
    final before = chat.state.messages.length;
    await chat.sendText('مرحبا');
    expect(chat.state.messages, hasLength(before));
    expect(chat.state.notice, ChatNotice.sendFailed);
    await chat.close();
  });

  group('لقطة الشاشة', () {
    test('تُرسل سطر تنبيه مرة واحدة للقطات المتتالية', () async {
      final captures = StreamController<void>.broadcast();
      final chat = cubit(media: FakeChatMedia(screenCaptures: captures.stream));
      await chat.load();
      final before = chat.state.messages.length;
      captures
        ..add(null)
        ..add(null);
      await Future<void>.delayed(Duration.zero);
      expect(chat.state.messages, hasLength(before + 1));
      expect(chat.state.messages.last.kind, ChatMessageKind.screenshot);
      expect(chat.state.messages.last.isMine, isTrue);
      expect(chat.state.notice, isNull);
      await chat.close();
      await captures.close();
    });

    test('في الشات المغلق لا تُرسل ولا يظهر تنبيه', () async {
      final captures = StreamController<void>.broadcast();
      final chat = cubit(
        id: 'session-3',
        media: FakeChatMedia(screenCaptures: captures.stream),
      );
      await chat.load();
      final before = chat.state.messages.length;
      captures.add(null);
      await Future<void>.delayed(Duration.zero);
      expect(chat.state.messages, hasLength(before));
      expect(chat.state.notice, isNull);
      await chat.close();
      await captures.close();
    });
  });
}
