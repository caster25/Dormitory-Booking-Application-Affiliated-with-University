import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/booking/data/datasources/booking_remote_datasource.dart';
import 'package:dorm_app/features/booking/presentation/viewmodels/booking_list_vm.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:dorm_app/features/booking/presentation/booking_l10n.dart';
import 'package:dorm_app/features/chat/presentation/chat_l10n.dart';
import 'package:dorm_app/features/chat/presentation/views/owner_chat_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class ListOfBookings extends BasePage<BookingListViewModel> {
  final String dormitoryId;
  final String ownerId;

  const ListOfBookings({
    super.key,
    required this.dormitoryId,
    required this.ownerId,
    required String chatRoomId,
  });

  @override
  BookingListViewModel createViewModel(BuildContext context) =>
      BookingListViewModel(dormitoryId: dormitoryId, ownerId: ownerId);

  Future<void> _openChat(
      BuildContext context, BookingListViewModel vm, String userId) async {
    try {
      final chatRoomId = await vm.findChatRoomId(userId);
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OwnerChatScreen(
            userId: userId,
            ownerId: ownerId,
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _confirmBooking(
      BuildContext context, BookingListViewModel vm, String userId) {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.bookingAcceptTitle),
        content: Text(l10n.bookingAcceptMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () async {
              try {
                await vm.confirmBooking(userId);
                messenger.showSnackBar(
                  SnackBar(
                      content: Text(l10n.bookingAccepted)),
                );
                if (dialogContext.mounted) Navigator.of(dialogContext).pop();
              } on BookingException catch (e) {
                messenger.showSnackBar(SnackBar(content: Text(l10n.bookingErrorMessage(e))));
                if (dialogContext.mounted) Navigator.of(dialogContext).pop();
              } catch (e) {
                debugPrint('booking action: $e');
                messenger.showSnackBar(
                  SnackBar(content: Text(l10n.bookingError)),
                );
              }
            },
            child: Text(l10n.commonConfirm),
          ),
        ],
      ),
    );
  }

  void _rejectBooking(
      BuildContext context, BookingListViewModel vm, String userId) {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.bookingRejectTitle),
        content: Text(l10n.bookingRejectMessage),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop(); // ปิด Dialog ถ้ายกเลิก
            },
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () async {
              try {
                await vm.rejectBooking(userId);
                // แสดงข้อความเมื่อปฏิเสธการจองเสร็จสิ้น
                messenger.showSnackBar(
                  SnackBar(content: Text(l10n.bookingRejected)),
                );
                // ปิด Dialog
                if (dialogContext.mounted) Navigator.of(dialogContext).pop();
              } catch (e) {
                debugPrint('booking action: $e');
                messenger.showSnackBar(
                  SnackBar(
                      content: Text(l10n.bookingRejectError)),
                );
              }
            },
            child: Text(l10n.bookingReject),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildContent(BuildContext context, BookingListViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.bookingListTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        errorBuilder: (_, error) =>
            Center(child: Text(context.l10n.commonErrorWithDetail(error))),
        builder: (context) {
          final bookings = vm.bookings;
          if (bookings.isEmpty) {
            return Center(child: Text(context.l10n.bookingListEmpty));
          }
          return ListView.builder(
            itemCount: bookings.length,
            itemBuilder: (context, index) =>
                _buildBookingCard(context, vm, bookings[index]),
          );
        },
      ),
    );
  }

  Widget _buildBookingCard(BuildContext context, BookingListViewModel vm,
      Map<String, dynamic> booking) {
    final String userId = booking['userId'];
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
        side: const BorderSide(color: Colors.grey, width: 1),
      ),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 30, color: Colors.white),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.buildText(
                      text: booking['username'] ?? context.l10n.commonNoName,
                      fontSize: 18,
                      isBold: true),
                  const SizedBox(height: 5),
                  TextWidget.buildText(
                    text: context.l10n.labelValue(context.l10n.labelEmail,
                        booking['email'] ?? context.l10n.bookingNoEmail),
                  ),
                  const SizedBox(height: 5),
                  TextWidget.buildText(
                    text:
                        context.l10n.labelValue(context.l10n.labelPhone,
                        vm.phoneOf(booking) ?? context.l10n.bookingNoPhone),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10, // ระยะห่างระหว่างปุ่ม
                    children: [
                      ElevatedButton(
                        onPressed: vm.isBusy
                            ? null
                            : () => _confirmBooking(context, vm, userId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsApp.green, // สีปุ่มยืนยัน
                        ),
                        child: TextWidget.buildText(text: context.l10n.bookingAcceptButton),
                      ),
                      ElevatedButton(
                        onPressed: vm.isBusy
                            ? null
                            : () => _rejectBooking(context, vm, userId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsApp.red, // สีปุ่มปฏิเสธ
                        ),
                        child: TextWidget.buildText(text: context.l10n.bookingRejectButton),
                      ),
                      ElevatedButton(
                        onPressed: () => _openChat(context, vm, userId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsApp.blue, // สีปุ่มสนทนา
                        ),
                        child: TextWidget.buildText(text: context.l10n.chatOpen),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
