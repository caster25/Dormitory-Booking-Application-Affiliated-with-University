import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/booking/presentation/views/booking_list_page.dart';
import 'package:dorm_app/features/booking/presentation/views/tenant_list_page.dart';
import 'package:dorm_app/features/chat/presentation/views/owner_group_chat_page.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/owner_dorms_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_thumbnail.dart';
import 'package:flutter/material.dart';

class OwnerDormListScreen extends BasePage<OwnerDormsViewModel> {
  const OwnerDormListScreen({super.key});

  @override
  OwnerDormsViewModel createViewModel(BuildContext context) =>
      OwnerDormsViewModel();

  @override
  Widget buildContent(BuildContext context, OwnerDormsViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      body: ViewStateBuilder(
        viewModel: vm,
        errorBuilder: (context, _) => Center(child: Text(l10n.commonLoadError)),
        builder: (context) {
          if (vm.dorms.isEmpty) {
            return Center(child: Text(l10n.dormNoDormitories));
          }
          return ListView.builder(
            itemCount: vm.dorms.length,
            itemBuilder: (context, index) {
              final doc = vm.dorms[index];
              final dorm = doc.data();
              final tenants = List<String>.from(dorm['tenants'] ?? const []);
              return Card(
                margin: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    TextWidget.buildText(
                        text: l10n.dormTitle(dorm), isBold: true),
                    ListTile(
                      leading: DormThumbnail(dorm: dorm),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget.buildText(
                              text: l10n.labelValue(
                                  l10n.labelPrice,
                                  l10n.unitBahtPerTerm(
                                      context.formatNumber(dorm['price'])))),
                          TextWidget.buildText(
                              text: l10n.labelValue(l10n.labelAvailableRooms,
                                  l10n.unitRooms(dorm['availableRooms'] ?? 0))),
                          TextWidget.buildText(
                              text: l10n.labelValue(l10n.labelTotalRooms,
                                  l10n.unitRooms(dorm['totalRooms'] ?? 0))),
                          TextWidget.buildText(
                              text: l10n.labelValue(l10n.labelTenants,
                                  l10n.unitPeople(tenants.length))),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.people),
                            tooltip: l10n.tooltipTenants,
                            onPressed: () => _push(
                                context, ListOfTenants(dormitoryId: doc.id)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.book),
                            tooltip: l10n.tooltipBookings,
                            onPressed: () => _withOwner(
                              context,
                              vm,
                              (ownerId) => ListOfBookings(
                                dormitoryId: doc.id,
                                ownerId: ownerId,
                                chatRoomId: dorm['chatRooomId'] ?? '',
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.chat),
                            tooltip: l10n.tooltipAllChats,
                            onPressed: () => _withOwner(
                              context,
                              vm,
                              (ownerId) => OwnerAllChatScreen(
                                ownerId: ownerId,
                                chatGroupId: dorm['chatGroupId'] ?? '',
                                userId: ownerId,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _push(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  void _withOwner(BuildContext context, OwnerDormsViewModel vm,
      Widget Function(String ownerId) builder) {
    final ownerId = vm.ownerId;
    if (ownerId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.userLoadFailed)));
      return;
    }
    _push(context, builder(ownerId));
  }
}
