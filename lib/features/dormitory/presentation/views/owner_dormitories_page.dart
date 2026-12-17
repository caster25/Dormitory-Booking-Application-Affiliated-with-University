import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/data/models/dormitory_model.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/owner_dorms_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/views/dorm_info_page.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_thumbnail.dart';
import 'package:flutter/material.dart';

class DormitoryListOwnerScreen extends BasePage<OwnerDormsViewModel> {
  const DormitoryListOwnerScreen({super.key});

  @override
  OwnerDormsViewModel createViewModel(BuildContext context) =>
      OwnerDormsViewModel();

  @override
  Widget buildContent(BuildContext context, OwnerDormsViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildAppBar(title: l10n.navDormList, context: context),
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
              final data = doc.data();
              final dormitory = Dormitory.fromFirestore(data, doc.id)
                ..id = doc.id;
              if (dormitory.name.isEmpty) dormitory.name = l10n.commonNoName;
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: DormThumbnail(dorm: data, size: 70),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget.buildText(
                                text:
                                    '${dormitory.name} (${l10n.dormTypeName(dormitory.dormType)})',
                                fontSize: 18,
                                isBold: true),
                            const SizedBox(height: 4),
                            TextWidget.buildText(
                                text: l10n.labelValue(
                                    l10n.labelPrice,
                                    l10n.unitBahtPerTerm(
                                        context.formatNumber(dormitory.price)))),
                            TextWidget.buildText(
                                text: l10n.labelValue(l10n.labelAvailableRooms,
                                    l10n.unitRooms(dormitory.availableRooms))),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Details(
                                dormitory: dormitory, dormitoryId: doc.id),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
