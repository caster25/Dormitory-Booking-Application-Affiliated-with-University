import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

enum ChatLookupError { noConversation, userNotFound, dormitoryNotFound }

class ChatLookupException implements Exception {
  const ChatLookupException(this.reason);
  final ChatLookupError reason;

  static const noConversation =
      ChatLookupException(ChatLookupError.noConversation);
  static const userNotFound = ChatLookupException(ChatLookupError.userNotFound);
  static const dormitoryNotFound =
      ChatLookupException(ChatLookupError.dormitoryNotFound);

  @override
  String toString() => 'ChatLookupException(${reason.name})';
}

class ChatRemoteDataSource {
  ChatRemoteDataSource({FirebaseFirestore? firestore, FirebaseStorage? storage})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');
  CollectionReference<Map<String, dynamic>> get _dormitories =>
      _firestore.collection('dormitories');

  Future<String> findChatRoomId({
    required String userId,
    required String dormitoryId,
  }) async {
    final userSnapshot = await _users.doc(userId).get();
    if (!userSnapshot.exists) throw ChatLookupException.userNotFound;

    final userChatRoomIds = userSnapshot.data()?['chatRoomId'] as List?;
    if (userChatRoomIds == null || userChatRoomIds.isEmpty) {
      throw ChatLookupException.noConversation;
    }

    final dormitorySnapshot = await _dormitories.doc(dormitoryId).get();
    if (!dormitorySnapshot.exists) throw ChatLookupException.dormitoryNotFound;

    final dormitoryChatRoomIds =
        dormitorySnapshot.data()?['chatRoomId'] as List?;
    if (dormitoryChatRoomIds == null || dormitoryChatRoomIds.isEmpty) {
      throw ChatLookupException.noConversation;
    }

    for (final chatRoomId in userChatRoomIds) {
      if (dormitoryChatRoomIds.contains(chatRoomId)) return chatRoomId as String;
    }
    throw ChatLookupException.noConversation;
  }

  Future<String> findGroupChatId({
    required String userId,
    required String dormitoryId,
  }) async {
    final userSnapshot = await _users.doc(userId).get();
    if (!userSnapshot.exists) throw ChatLookupException.userNotFound;

    final userChatRoomIds = userSnapshot.data()?['chatRoomId'] as List?;
    if (userChatRoomIds == null || userChatRoomIds.isEmpty) {
      throw ChatLookupException.noConversation;
    }

    final dormitorySnapshot = await _dormitories.doc(dormitoryId).get();
    if (!dormitorySnapshot.exists) throw ChatLookupException.dormitoryNotFound;

    final chatGroupId = dormitorySnapshot.data()?['chatGroupId'] as String?;
    if (chatGroupId == null) throw ChatLookupException.noConversation;
    return chatGroupId;
  }

  CollectionReference<Map<String, dynamic>> _messagesOf(String roomId) =>
      _firestore.collection('messages').doc(roomId).collection('messages');

  Stream<QuerySnapshot<Map<String, dynamic>>> watchMessages(String roomId) =>
      _messagesOf(roomId).orderBy('createdAt').snapshots();

  Future<void> sendMessage(String roomId, Map<String, dynamic> data) =>
      _messagesOf(roomId).add(data);

  Future<Map<String, dynamic>?> getMessage(String roomId, String messageId) async =>
      (await _messagesOf(roomId).doc(messageId).get()).data();

  Future<void> deleteMessage(String roomId, String messageId) =>
      _messagesOf(roomId).doc(messageId).delete();

  Future<String> uploadChatImage(File imageFile) async {
    final imageRef = _storage
        .ref()
        .child('chat_images/${DateTime.now().millisecondsSinceEpoch}.jpg');
    await imageRef.putFile(imageFile);
    return imageRef.getDownloadURL();
  }

  Future<String> getUsername(String userId) async {
    final userDoc = await _users.doc(userId).get();
    return userDoc.data()?['username'] ?? 'Unknown';
  }

  Future<Map<String, dynamic>?> getDormitory(String dormitoryId) async =>
      (await _dormitories.doc(dormitoryId).get()).data();

  Future<void> ensureChatRoom({
    required String chatRoomId,
    required String userId,
    required String ownerId,
    required String dormitoryId,
  }) async {
    final chatRooms = _firestore.collection('chatRooms');
    final chatRoomDoc = await chatRooms.doc(chatRoomId).get();
    if (!chatRoomDoc.exists) {
      await chatRooms.doc(chatRoomId).set({
        'userId': userId,
        'ownerId': ownerId,
        'dormitoryId': dormitoryId,
        'createdAt': Timestamp.now(),
      });
    }
  }

  Future<void> touchChatRoom(String chatRoomId) => _firestore
      .collection('chatRooms')
      .doc(chatRoomId)
      .update({'lastMessageTime': Timestamp.now()});
}
