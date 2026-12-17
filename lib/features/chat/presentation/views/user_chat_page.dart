import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/chat/presentation/viewmodels/chat_vm.dart';
import 'package:dorm_app/features/chat/presentation/widgets/chat_view.dart';
import 'package:flutter/material.dart';

class ChatScreen extends BasePage<UserChatViewModel> {
  final String userId;
  final String ownerId;
  final String dormitoryId;
  final String chatRoomId;

  const ChatScreen({
    required this.userId,
    required this.ownerId,
    required this.dormitoryId,
    super.key,
    required this.chatRoomId,
  });

  @override
  UserChatViewModel createViewModel(BuildContext context) => UserChatViewModel(
        userId: userId,
        ownerId: ownerId,
        dormitoryId: dormitoryId,
        chatRoomId: chatRoomId,
      );

  @override
  Widget buildContent(BuildContext context, UserChatViewModel vm) {
    return ChatView(
      vm: vm,
      textColor: Colors.black45,
      inputFillColor: Colors.white,
      bubbleHorizontalMargin: 9.0,
      timestampBuilder: (timestamp) =>
          TextWidget.buildText(text: timestamp, color: ColorsApp.red),
    );
  }
}
