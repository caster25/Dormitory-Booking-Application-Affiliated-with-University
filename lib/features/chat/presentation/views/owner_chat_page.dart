import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/features/chat/presentation/viewmodels/chat_vm.dart';
import 'package:dorm_app/features/chat/presentation/widgets/chat_view.dart';
import 'package:flutter/material.dart';

class OwnerChatScreen extends BasePage<OwnerChatViewModel> {
  final String ownerId;
  final String userId;
  final String chatRoomId;

  const OwnerChatScreen({
    required this.ownerId,
    required this.userId,
    required this.chatRoomId,
    super.key,
  });

  @override
  OwnerChatViewModel createViewModel(BuildContext context) =>
      OwnerChatViewModel(userId: userId, chatRoomId: chatRoomId);

  @override
  Widget buildContent(BuildContext context, OwnerChatViewModel vm) =>
      ChatView(vm: vm);
}
