import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/booking/presentation/viewmodels/tenant_list_vm.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:dorm_app/features/chat/presentation/chat_l10n.dart';
import 'package:dorm_app/features/chat/presentation/views/owner_chat_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class ListOfTenants extends BasePage<TenantListViewModel> {
  final String dormitoryId;

  const ListOfTenants({super.key, required this.dormitoryId});

  @override
  TenantListViewModel createViewModel(BuildContext context) =>
      TenantListViewModel(dormitoryId: dormitoryId);

  void _showPasswordDialog(
      BuildContext context, TenantListViewModel vm, String tenantId) {
    final passwordController = TextEditingController();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.tenantRemoveTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.tenantRemoveMessage),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: l10n.labelPassword),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.commonCancel),
            ),
            TextButton(
              onPressed: () async {
                // ตรวจสอบรหัสผ่าน
                final removed = await vm.removeTenant(tenantId,
                    password: passwordController.text);
                if (removed) {
                  // รหัสผ่านถูกต้อง ทำการลบผู้เช่า
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n.tenantRemoved)),
                  );
                } else {
                  // รหัสผ่านไม่ถูกต้อง แสดงข้อผิดพลาด
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n.passwordIncorrect)),
                  );
                }
              },
              child: Text(l10n.commonConfirm),
            ),
          ],
        );
      },
    ).whenComplete(passwordController.dispose);
  }

  Future<void> _openChat(
      BuildContext context, TenantListViewModel vm, String userId) async {
    try {
      final chatRoomId = await vm.findChatRoomId(userId);
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OwnerChatScreen(
            userId: userId,
            ownerId: 'ownerId', // เปลี่ยนเป็น ID ของเจ้าของหอพักที่เหมาะสม
            chatRoomId: chatRoomId,
          ),
        ),
      );
    } on ChatLookupException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.chatLookupMessage(e))));
      }
    }
  }

  @override
  Widget buildContent(BuildContext context, TenantListViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.tenantListTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        errorBuilder: (_, error) =>
            Center(child: Text(context.l10n.commonErrorWithDetail(error))),
        builder: (context) {
          final tenants = vm.tenants;
          if (tenants.isEmpty) {
            return Center(child: Text(context.l10n.tenantsNoneInDorm));
          }
          return ListView.builder(
            itemCount: tenants.length,
            itemBuilder: (context, index) =>
                _buildTenantCard(context, vm, tenants[index]),
          );
        },
      ),
    );
  }

  Widget _buildTenantCard(BuildContext context, TenantListViewModel vm,
      Map<String, dynamic> tenant) {
    final String tenantId = tenant['iduser'];
    final avatarUrl = TenantListViewModel.avatarUrl(tenant);
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
        side: const BorderSide(color: ColorsApp.grey, width: 1),
      ),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // รูปประจำตัวผู้เช่า (ตัวอย่าง: Icon)
            CircleAvatar(
              radius: 30,
              backgroundColor: ColorsApp.grey,
              backgroundImage:
                  avatarUrl != null ? NetworkImage(avatarUrl) : null,
              child: avatarUrl == null
                  ? const Icon(
                      Icons.person, // แสดงไอคอนผู้ใช้แทน
                      size: 30,
                      color: Colors.white,
                    )
                  : null, // ถ้ามีรูปภาพก็ไม่แสดงไอคอน
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.buildText(
                      text: '${tenant['fullname']}',
                      fontSize: 18,
                      isBold: true),
                  TextWidget.buildText(text: tenant['email'] ?? ''),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () => _openChat(context, vm, tenantId),
                        child: Text(context.l10n.chatMessageButton),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        color: ColorsApp.red,
                        onPressed: vm.isBusy
                            ? null
                            : () => _showPasswordDialog(context, vm, tenantId),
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
