import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/booking/presentation/viewmodels/my_dorm_vm.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/features/chat/presentation/chat_l10n.dart';
import 'package:dorm_app/features/chat/presentation/views/user_chat_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class DormitoryDetailsScreen extends BasePage<MyDormViewModel> {
  final String userId;

  const DormitoryDetailsScreen({super.key, required this.userId});

  @override
  MyDormViewModel createViewModel(BuildContext context) =>
      MyDormViewModel(userId: userId);

  Future<void> _navigateToChat(
    BuildContext context,
    MyDormViewModel vm,
    String ownerId, {
    bool isGroupChat = false,
  }) async {
    final dormitoryId = vm.currentDormitoryId!;
    try {
      final chatId = await vm.findChatId(isGroupChat: isGroupChat);
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ChatScreen(
            userId: userId,
            ownerId: ownerId,
            chatRoomId: chatId,
            dormitoryId: dormitoryId,
          ),
        ),
      );
    } on ChatLookupException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.chatLookupMessage(e))),
        );
      }
    }
  }

  Future<void> _showDormitoryDetails(
      BuildContext context, MyDormViewModel vm, String dormitoryId) async {
    final l10n = context.l10n;
    final dormitoryData = await vm.fetchDormitory(dormitoryId);
    if (!context.mounted) return;

    if (dormitoryData == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: TextWidget.buildText(text: l10n.dormNotFound)),
      );
      return;
    }

    // ดึงข้อมูลภาพจาก Array
    final List<dynamic> imageUrls = dormitoryData['imageUrl'] ?? [];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: TextWidget.buildText(
              text: l10n.dormDetailTitleWithName(dormitoryData['name'] ?? ''),
              fontSize: 24,
              isBold: true),
          content: SizedBox(
            width: double.maxFinite, // กำหนดความกว้างให้เต็มที่
            child: Column(
              mainAxisSize: MainAxisSize.min, // ปรับให้มีขนาดตามเนื้อหา
              children: <Widget>[
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelAddress, dormitoryData['address'] ?? '-')),
                TextWidget.buildText(
                    text:
                        l10n.labelValue(l10n.labelAvailableRooms,
                        l10n.unitRooms(dormitoryData['availableRooms'] ?? 0))),
                TextWidget.buildText(
                    text:
                        l10n.labelValue(l10n.labelTotalRooms,
                        l10n.unitRooms(dormitoryData['totalRooms'] ?? 0))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelDormType,
                        l10n.dormTypeName(dormitoryData['dormType']))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelPrice,
                        l10n.unitBahtPerTerm(context.formatNumber(dormitoryData['price'])))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelSecurityDeposit,
                        l10n.unitBaht(context.formatNumber(dormitoryData['securityDeposit'])))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelFurnitureFee,
                        l10n.unitBaht(context.formatNumber(dormitoryData['furnitureFee'])))),
                TextWidget.buildText(
                    text:
                        l10n.labelValue(l10n.labelElectricity,
                        l10n.unitBahtPerUnit(dormitoryData['electricityRate'] ?? '-'))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelWater,
                        l10n.unitBahtPerUnit(dormitoryData['waterRate'] ?? '-'))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelRoomType,
                        l10n.roomTypeName(dormitoryData['roomType']))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelResidents,
                        l10n.unitPeople(dormitoryData['occupants'] ?? '-'))),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelRules, dormitoryData['rule'] ?? '-')),
                TextWidget.buildText(
                    text: l10n.labelValue(l10n.labelEquipment, dormitoryData['equipment'] ?? '-')),

                // ใช้ PageView เพื่อแสดงภาพทั้งหมด
                SizedBox(
                  height: 200, // กำหนดความสูงของภาพ
                  child: PageView.builder(
                    itemCount: imageUrls.length,
                    itemBuilder: (context, index) {
                      return Image.network(
                        imageUrls[index],
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: TextWidget.buildText(text: l10n.commonClose),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showReviewDialog(
      BuildContext context, MyDormViewModel vm, String dormitoryId) {
    final reviewController = TextEditingController();
    double rating = 0;

    // ดึง userId จาก Firebase Authentication
    final String? reviewerId = vm.signedInUserId;

    if (reviewerId == null) {
      debugPrint('Review: no signed-in user');
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.reviewWrite),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: reviewController,
                decoration:
                    InputDecoration(hintText: l10n.reviewHint),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              RatingBar.builder(
                initialRating: 0,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) => const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                onRatingUpdate: (newRating) => rating = newRating,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: Text(l10n.commonCancel),
            ),
            TextButton(
              onPressed: () async {
                final reviewText = reviewController.text.trim();
                if (reviewText.isNotEmpty && rating > 0) {
                  try {
                    await vm.submitReview(
                      dormitoryId: dormitoryId,
                      reviewText: reviewText,
                      rating: rating,
                      reviewerId: reviewerId,
                    );
                  } catch (e) {
                    debugPrint('Error submitting review: $e');
                    messenger.showSnackBar(
                      SnackBar(
                          content: Text(l10n.reviewSaveError)),
                    );
                  }
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                } else {
                  // แจ้งเตือนผู้ใช้กรณีที่ยังไม่ได้กรอกข้อมูลหรือคะแนนไม่ถูกต้อง
                  messenger.showSnackBar(
                    SnackBar(
                        content: TextWidget.buildText(
                            text: l10n.reviewIncomplete)),
                  );
                }
              },
              child: Text(l10n.reviewSubmit),
            ),
          ],
        );
      },
    ).whenComplete(reviewController.dispose);
  }

  @override
  Widget buildContent(BuildContext context, MyDormViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.myDormTitle, context: context),
      body: vm.isLoading
          ? const Center(
              child:
                  CircularProgressIndicator()) // แสดง Loading เมื่อยังโหลดอยู่
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.buildText(
                      text: context.l10n.myDormCurrent, fontSize: 24, isBold: true),
                  const SizedBox(height: 8),
                  vm.hasCurrentDorm // เช็คว่ามีข้อมูลหอพักปัจจุบัน
                      ? _buildCurrentDormCard(context, vm)
                      : TextWidget.buildText(
                          text: context.l10n.myDormNone,
                          fontSize: 18,
                          color: ColorsApp.red),
                ],
              ),
            ),
    );
  }

  Widget _buildCurrentDormCard(BuildContext context, MyDormViewModel vm) {
    final currentDormitoryId = vm.currentDormitoryId!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0), // เพิ่ม Padding ให้กับ Card
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: TextWidget.buildText(
                      text: context.l10n.labelValue(context.l10n.labelDormName,
                          vm.currentDormName ?? context.l10n.commonNoName),
                      fontSize: 18,
                      isBold: true),
                  subtitle:
                      TextWidget.buildText(text: context.l10n.myDormInfo),
                ),
                const SizedBox(
                    height: 8), // เพิ่มช่องว่างระหว่าง ListTile และปุ่ม
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch, // ให้ปุ่มขยายเต็มความกว้าง
                  children: [
                    ElevatedButton(
                      onPressed: () => _navigateToChat(
                          context, vm, currentDormitoryId,
                          isGroupChat: false),
                      child: TextWidget.buildText(
                          text: context.l10n.chatOwnerButton),
                    ),
                    const SizedBox(height: 8), // เพิ่มระยะห่างระหว่างปุ่ม
                    ElevatedButton(
                      onPressed: () =>
                          _navigateToChat(context, vm, "", isGroupChat: true),
                      child: TextWidget.buildText(text: context.l10n.chatGroupButton),
                    ),
                  ],
                ),
                const SizedBox(
                    height: 8), // เพิ่มช่องว่างระหว่างปุ่มแชทกับปุ่มรีวิว
                Center(
                  child: ElevatedButton(
                    onPressed: () =>
                        _showReviewDialog(context, vm, currentDormitoryId),
                    child: TextWidget.buildText(text: context.l10n.reviewDorm),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                icon: const Icon(
                    Icons.info_outline), // ไอคอนสำหรับดูรายละเอียด
                onPressed: () =>
                    _showDormitoryDetails(context, vm, currentDormitoryId),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
