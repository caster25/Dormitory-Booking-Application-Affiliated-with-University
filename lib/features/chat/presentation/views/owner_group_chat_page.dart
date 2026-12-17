import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/features/chat/presentation/viewmodels/chat_vm.dart';
import 'package:dorm_app/features/chat/presentation/widgets/chat_view.dart';
import 'package:flutter/material.dart';

class OwnerAllChatScreen extends BasePage<GroupChatViewModel> {
  final String ownerId;
  final String userId;
  final String chatGroupId;

  const OwnerAllChatScreen({
    required this.ownerId,
    required this.userId,
    required this.chatGroupId,
    super.key,
  });

  @override
  GroupChatViewModel createViewModel(BuildContext context) =>
      GroupChatViewModel(chatGroupId: chatGroupId);

  @override
  Widget buildContent(BuildContext context, GroupChatViewModel vm) =>
      ChatView(vm: vm);
}
