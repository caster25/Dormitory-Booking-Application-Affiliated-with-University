import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/full_screen_image.dart';
import 'package:dorm_app/features/chat/presentation/chat_l10n.dart';
import 'package:dorm_app/features/chat/presentation/viewmodels/chat_vm.dart';
import 'package:dorm_app/features/chat/presentation/widgets/encryption_badge.dart';
import 'package:flutter/material.dart';

class ChatView extends StatelessWidget {
  const ChatView({
    super.key,
    required this.vm,
    this.textColor = Colors.black87,
    this.inputFillColor,
    this.bubbleHorizontalMargin = 8.0,
    this.timestampBuilder,
  });

  final ChatViewModel vm;
  final Color textColor;
  final Color? inputFillColor;
  final double bubbleHorizontalMargin;
  final Widget Function(String timestamp)? timestampBuilder;

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _send(BuildContext context, Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      if (context.mounted) {
        _showSnackBar(context, context.l10n.chatSendFailed('$e'));
      }
    }
  }

  void _showMessageOptions(BuildContext context, String messageId) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return ListView(
          children: [
            ListTile(
              title: Text(context.l10n.chatDeleteMessage),
              onTap: () {
                Navigator.pop(sheetContext);
                _deleteMessage(context, messageId);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteMessage(BuildContext context, String messageId) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    try {
      await vm.deleteMessage(messageId);
      messenger.showSnackBar(SnackBar(content: Text(l10n.chatMessageDeleted)));
    } on ChatActionException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.chatActionMessage(e))));
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.chatDeleteFailed('$e'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(
        title: vm.title ??
            (vm.isGroup ? context.l10n.chatGroupTitle : context.l10n.chatTenantTitle),
        context: context,
        actions: vm.usesEncryption
            ? [EncryptionBadge(encrypted: vm.isEncrypted)]
            : null,
      ),
      body: Column(
        children: [
          Expanded(
            child: vm.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: vm.scrollController,
                    itemCount: vm.messages.length,
                    itemBuilder: (context, index) {
                      final doc = vm.messages[index];
                      return _buildBubble(context, doc.id, doc.data());
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.photo, color: Colors.purple),
                  onPressed: vm.isBusy
                      ? null
                      : () => _send(context, vm.pickAndSendImages),
                ),
                Expanded(
                  child: TextField(
                    controller: vm.messageController,
                    focusNode: vm.focusNode,
                    decoration: InputDecoration(
                      labelText: context.l10n.chatInputHint,
                      filled: true,
                      fillColor: inputFillColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.purple),
                  onPressed: () => _send(context, vm.sendText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(
      BuildContext context, String messageId, Map<String, dynamic> message) {
    final isMe = message['senderId'] == vm.currentUserId;
    final imageUrls = (message['imageUrls'] as List?)?.cast<String>() ?? const [];
    final text = vm.displayText(message, context.l10n.lockedMessageLabels);
    final timestamp = ChatViewModel.formatTimestamp(message['createdAt']);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: vm.canDelete(message)
            ? () => _showMessageOptions(context, messageId)
            : null,
        child: Container(
          margin: EdgeInsets.symmetric(
              vertical: 4.0, horizontal: bubbleHorizontalMargin),
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 14.0),
          decoration: BoxDecoration(
            color: isMe ? Colors.blue[100] : Colors.grey[300],
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (imageUrls.isNotEmpty)
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: imageUrls
                      .map((url) => GestureDetector(
                            onTap: () => showImageDialog(context, url),
                            child: Image.network(
                              url,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ))
                      .toList(),
                ),
              if (text.isNotEmpty)
                Text(
                  text,
                  style: TextStyle(color: textColor, fontSize: 16.0),
                ),
              const SizedBox(height: 5),
              Text(
                vm.nameOf(message['senderId']) ?? context.l10n.commonUnknownUser,
                style: const TextStyle(color: Colors.black45, fontSize: 12.0),
              ),
              timestampBuilder?.call(timestamp) ??
                  Text(
                    timestamp,
                    style:
                        const TextStyle(color: Colors.black45, fontSize: 10.0),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
