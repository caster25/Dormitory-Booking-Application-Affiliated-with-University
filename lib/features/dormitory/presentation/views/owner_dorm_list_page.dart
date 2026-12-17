import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/owner_dorms_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/views/dorm_add_page.dart';
import 'package:dorm_app/features/dormitory/presentation/views/dorm_edit_page.dart';
import 'package:dorm_app/features/dormitory/presentation/views/dorm_review_page.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_thumbnail.dart';
import 'package:flutter/material.dart';

class DormitoryListScreen extends BasePage<OwnerDormsViewModel> {
  const DormitoryListScreen({super.key});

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
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextWidget.buildText(text: l10n.dormNoDormitories),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _push(context, const DormitoryFormScreen()),
                    child: TextWidget.buildText(text: l10n.dormAddButton),
                  ),
                ],
              ),
            );
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: TextWidget.buildText(
                          text: l10n.dormOwnedCount(vm.dorms.length),
                          fontSize: 18,
                          isBold: true),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () =>
                          _push(context, const DormitoryFormScreen()),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: vm.dorms.length,
                  itemBuilder: (context, index) {
                    final doc = vm.dorms[index];
                    final dorm = doc.data();
                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: InkWell(
                        onTap: () => _push(context,
                            DormReview(dormitoryId: doc.id, dormitory: dorm)),
                        child: ListTile(
                          leading: DormThumbnail(dorm: dorm),
                          title: TextWidget.buildText(text: l10n.dormTitle(dorm)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget.buildText(
                                  text: l10n.labelValue(
                                      l10n.labelPrice,
                                      l10n.unitBahtPerTerm(
                                          context.formatNumber(dorm['price'])))),
                              TextWidget.buildText(
                                  text: l10n.labelValue(l10n.labelTotalRooms,
                                      l10n.unitRooms(dorm['totalRooms'] ?? 0))),
                              TextWidget.buildText(
                                  text: l10n.labelValue(
                                      l10n.labelAvailableRooms,
                                      l10n.unitRooms(
                                          dorm['availableRooms'] ?? 0))),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _push(
                              context,
                              DormitoryEditDetailsScreen(
                                  dormitoryId: doc.id, dormitory: dorm),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _push(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));
}
