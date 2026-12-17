import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/booking/presentation/viewmodels/book_dorm_vm.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:dorm_app/features/chat/presentation/chat_l10n.dart';
import 'package:dorm_app/features/chat/presentation/views/user_chat_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class BookDorm extends BasePage<BookDormViewModel> {
  final String userId;

  const BookDorm({required this.userId, super.key});

  @override
  BookDormViewModel createViewModel(BuildContext context) =>
      BookDormViewModel(userId: userId);

  Future<void> _navigateToChat(BuildContext context, BookDormViewModel vm) async {
    final dormitoryId = vm.bookedDormId!;
    final ownerId = vm.ownerId;
    try {
      final chatRoomId = await vm.findChatRoomId();
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ChatScreen(
            userId: userId,
            ownerId: ownerId,
            dormitoryId: dormitoryId,
            chatRoomId: chatRoomId,
          ),
        ),
      );
    } on ChatLookupException catch (e) {
      if (context.mounted) {
        _showSnackBar(context, context.l10n.chatLookupMessage(e));
      }
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget buildContent(BuildContext context, BookDormViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.myBookingTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        errorBuilder: (_, __) =>
            Center(child: Text(context.l10n.commonLoadError)),
        builder: (context) => _buildBody(context, vm),
      ),
    );
  }

  Widget _buildBody(BuildContext context, BookDormViewModel vm) {
    final bookedDormId = vm.bookedDormId;
    if (!vm.userExists || bookedDormId == null || bookedDormId.isEmpty) {
      return Center(child: Text(context.l10n.myBookingNone));
    }
    if (vm.dormLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (vm.dormError != null) {
      return Center(child: Text(context.l10n.commonLoadError));
    }
    if (vm.dorm == null) {
      return Center(child: Text(context.l10n.dormNotFound));
    }

    final imageUrl = vm.imageUrl;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 5,
        child: Column(
          children: [
            ListTile(
              leading: imageUrl.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    )
                  : const Icon(Icons.image, size: 50),
              title: Text(
                vm.dormName ?? context.l10n.commonNoName,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text(
                context.l10n.labelValue(context.l10n.labelPrice,
                    context.l10n.unitBahtPerTerm(context.formatNumber(vm.price))),
                style: const TextStyle(fontSize: 14),
              ),
            ),
            if (!vm.isBookingCanceled) ...[
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: vm.isBusy
                    ? null
                    : () => _showConfirmationDialog(context, vm),
                child: Text(context.l10n.myBookingCancel),
              ),
              ElevatedButton(
                onPressed: () => _navigateToChat(context, vm),
                child: Text(context.l10n.chatWithOwner),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context, BookDormViewModel vm) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: TextWidget.buildText(text: context.l10n.myBookingCancelTitle),
          content:
              TextWidget.buildText(text: context.l10n.myBookingCancelMessage),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(context.l10n.commonCancel),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                await _cancelBooking(context, vm);
              },
              child: Text(context.l10n.commonConfirm),
            ),
          ],
        );
      },
    );
  }

  Future<void> _cancelBooking(BuildContext context, BookDormViewModel vm) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    try {
      await vm.cancelBooking();
      messenger.showSnackBar(
          SnackBar(content: Text(l10n.myBookingCancelled)));
    } catch (error) {
      messenger.showSnackBar(
          SnackBar(content: Text(l10n.commonErrorWithDetail(error))));
    }
  }
}
