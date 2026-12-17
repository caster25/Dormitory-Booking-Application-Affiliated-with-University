import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/base/name_cache_mixin.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_encryption_session.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

enum ChatActionError { messageMissing, notOwnMessage }

class ChatActionException implements Exception {
  const ChatActionException(this.reason);
  final ChatActionError reason;

  @override
  String toString() => 'ChatActionException(${reason.name})';
}

abstract class ChatViewModel extends BaseViewModel with NameCacheMixin {
  ChatViewModel({
    required this.roomId,
    ChatRemoteDataSource? dataSource,
    FirebaseAuth? auth,
  })  : dataSource = dataSource ?? ChatRemoteDataSource(),
        _auth = auth ?? FirebaseAuth.instance;

  final String roomId;
  @protected
  final ChatRemoteDataSource dataSource;
  final FirebaseAuth _auth;

  final messageController = TextEditingController();
  final focusNode = FocusNode();
  final scrollController = ScrollController();

  final Completer<ChatEncryptionSession?> _sessionReady = Completer();

  ChatEncryptionSession? _session;
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _messages = const [];

  String? get currentUserId => _auth.currentUser?.uid;
  ChatEncryptionSession? get session => _session;
  bool get isEncrypted => _session?.canEncrypt ?? false;
  List<QueryDocumentSnapshot<Map<String, dynamic>>> get messages => _messages;

  /// Null means the page shows a generic localized title.
  String? get title;

  bool get isGroup => false;

  @protected
  bool get encrypted => true;

  bool get usesEncryption => encrypted;

  @protected
  Future<String?> resolvePeerUid();

  @protected
  Map<String, dynamic> get extraMessageFields => const {};

  @protected
  Future<void> afterSend() async {}

  bool canDelete(Map<String, dynamic> message) => true;

  @override
  Future<void> onInit() async {
    focusNode.addListener(_onFocusChanged);
    subscribe(
      dataSource.watchMessages(roomId).asyncMap((snapshot) async {
        final session = await _sessionReady.future;
        await session?.prepare(snapshot.docs.map((d) => d.data()));
        return snapshot.docs;
      }),
      (docs) => _messages = docs,
    );
    _sessionReady.complete(encrypted ? _openSession() : null);
  }

  Future<ChatEncryptionSession?> _openSession() async {
    final myUid = currentUserId;
    if (myUid == null) return null;
    final peerUid = await resolvePeerUid();
    final session = await ChatEncryptionSession.open(
      myUid: myUid,
      peerUid: peerUid ?? '',
      roomId: roomId,
    );
    _session = session;
    notifyListeners();
    return session;
  }

  void _onFocusChanged() {
    if (focusNode.hasFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) => scrollToBottom());
    }
  }

  void scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  String displayText(Map<String, dynamic> message,
          [LockedMessageLabels labels = LockedMessageLabels.thai]) =>
      encrypted
          ? chatMessageText(_session, message, labels)
          : '${message['text'] ?? ''}';

  @override
  Future<String?> fetchName(String id) => dataSource.getUsername(id);

  static String formatTimestamp(Timestamp? timestamp) {
    if (timestamp == null) return '';
    return DateFormat('hh:mm a').format(timestamp.toDate());
  }

  Future<Map<String, dynamic>> _textPayload(String? text) async {
    if (text == null || text.isEmpty) return {'text': ''};
    if (!encrypted) return {'text': text};
    final session = await _sessionReady.future;
    if (session == null || !session.canEncrypt) return {'text': text};
    return session.encryptText(text);
  }

  Future<void> sendText() => _send(text: messageController.text);

  Future<void> pickAndSendImages() async {
    final pickedImages = await ImagePicker().pickMultiImage();
    if (pickedImages.isEmpty) return;
    await runBusy(() async {
      final imageUrls = <String>[];
      for (final pickedImage in pickedImages) {
        imageUrls.add(await dataSource.uploadChatImage(File(pickedImage.path)));
      }
      await _send(imageUrls: imageUrls);
    });
  }

  Future<void> _send({String? text, List<String>? imageUrls}) async {
    final hasText = text != null && text.isNotEmpty;
    final hasImages = imageUrls != null && imageUrls.isNotEmpty;
    if (!hasText && !hasImages) return;

    await dataSource.sendMessage(roomId, {
      ...await _textPayload(text),
      'createdAt': Timestamp.now(),
      'senderId': currentUserId,
      'imageUrls': imageUrls ?? [],
      ...extraMessageFields,
    });
    await afterSend();
    scrollToBottom();
    if (hasText) messageController.clear();
  }

  Future<void> deleteMessage(String messageId) async {
    await dataSource.deleteMessage(roomId, messageId);
  }

  @override
  void dispose() {
    focusNode.removeListener(_onFocusChanged);
    messageController.dispose();
    focusNode.dispose();
    scrollController.dispose();
    super.dispose();
  }
}

class UserChatViewModel extends ChatViewModel {
  UserChatViewModel({
    required this.userId,
    required this.ownerId,
    required this.dormitoryId,
    required String chatRoomId,
    super.dataSource,
    super.auth,
  }) : super(roomId: chatRoomId);

  final String userId;
  final String ownerId;
  final String dormitoryId;

  Map<String, dynamic>? _dormitory;
  Future<Map<String, dynamic>?>? _dormitoryFuture;

  @override
  String get title => _dormitory?['name'] ?? '';

  Future<Map<String, dynamic>?> _loadDormitory() =>
      _dormitoryFuture ??= dataSource.getDormitory(dormitoryId).then((data) {
        _dormitory = data;
        notifyListeners();
        return data;
      });

  @override
  Future<void> onInit() async {
    await super.onInit();
    _loadDormitory();
    dataSource
        .ensureChatRoom(
          chatRoomId: roomId,
          userId: userId,
          ownerId: ownerId,
          dormitoryId: dormitoryId,
        )
        .catchError((Object e) => debugPrint('ensureChatRoom: $e'));
  }

  @override
  Future<String?> resolvePeerUid() async {
    final dormitory = await _loadDormitory();
    return '${dormitory?['submittedBy'] ?? ownerId}';
  }

  @override
  Map<String, dynamic> get extraMessageFields => {'chatRoomId': roomId};

  @override
  Future<void> afterSend() => dataSource.touchChatRoom(roomId);

  @override
  bool canDelete(Map<String, dynamic> message) =>
      message['senderId'] == currentUserId;

  @override
  Future<void> deleteMessage(String messageId) async {
    final message = await dataSource.getMessage(roomId, messageId);
    if (message == null) {
      throw const ChatActionException(ChatActionError.messageMissing);
    }
    if (message['senderId'] != currentUserId) {
      throw const ChatActionException(ChatActionError.notOwnMessage);
    }
    await super.deleteMessage(messageId);
  }
}

class OwnerChatViewModel extends ChatViewModel {
  OwnerChatViewModel({
    required this.userId,
    required String chatRoomId,
    super.dataSource,
    super.auth,
  }) : super(roomId: chatRoomId);

  final String userId;

  @override
  String? get title => null;

  @override
  Future<String?> resolvePeerUid() async => userId;
}

class GroupChatViewModel extends ChatViewModel {
  GroupChatViewModel({
    required String chatGroupId,
    super.dataSource,
    super.auth,
  }) : super(roomId: chatGroupId);

  @override
  String? get title => null;

  @override
  bool get isGroup => true;

  @override
  bool get encrypted => false;

  @override
  Future<String?> resolvePeerUid() async => null;
}
