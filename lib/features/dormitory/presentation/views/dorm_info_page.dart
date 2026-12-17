import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/dormitory/data/models/dormitory_model.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/dorm_info_vm.dart';
import 'package:flutter/material.dart';

class Details extends BasePage<DormInfoViewModel> {
  const Details({super.key, required this.dormitory, required this.dormitoryId});

  final Dormitory dormitory;
  final String dormitoryId;

  static const _primary = Color.fromARGB(255, 153, 85, 240);
  static const _style = TextStyle(fontSize: 18);

  @override
  DormInfoViewModel createViewModel(BuildContext context) =>
      DormInfoViewModel(dormitory.tenants);

  @override
  Widget buildContent(BuildContext context, DormInfoViewModel vm) {
    final l10n = context.l10n;
    String money(num value) => l10n.unitBaht(context.formatNumber(value));
    Widget line(String label, Object value) =>
        Text(l10n.labelValue(label, value), style: _style);
    const gap = SizedBox(height: 8);

    return Scaffold(
      appBar: buildAppBar(
          title: l10n.dormDetailTitleWithName(dormitory.name),
          context: context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 5,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.labelValue(l10n.labelDormName, dormitory.name),
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _primary),
                ),
                gap,
                line(l10n.labelRoomType, l10n.roomTypeName(dormitory.roomType)),
                gap,
                line(l10n.labelResidents, l10n.unitPeople(dormitory.occupants)),
                gap,
                line(l10n.labelPrice,
                    l10n.unitBahtPerTerm(context.formatNumber(dormitory.price))),
                const Divider(height: 20, thickness: 1, color: _primary),
                line(l10n.labelDeposit, money(dormitory.securityDeposit)),
                gap,
                line(l10n.labelMaintenanceFee, money(dormitory.maintenanceFee)),
                gap,
                line(l10n.labelMonthlyRent, money(dormitory.monthlyRent)),
                const Divider(height: 20, thickness: 1, color: _primary),
                line(l10n.labelFurnitureFee, money(dormitory.furnitureFee)),
                gap,
                line(l10n.labelElectricity,
                    l10n.unitBahtPerUnit(dormitory.electricityRate)),
                gap,
                line(l10n.labelWater, l10n.unitBahtPerUnit(dormitory.waterRate)),
                const Divider(
                    height: 20,
                    thickness: 1,
                    color: Color.fromARGB(255, 143, 192, 233)),
                line(l10n.labelAvailableRooms,
                    l10n.unitRooms(dormitory.availableRooms)),
                gap,
                line(
                    l10n.labelAddress,
                    dormitory.address.isNotEmpty
                        ? dormitory.address
                        : l10n.commonNoData),
                gap,
                line(
                    l10n.labelEquipment,
                    dormitory.equipment.isNotEmpty
                        ? dormitory.equipment
                        : l10n.commonNoData),
                const Divider(
                    height: 20,
                    thickness: 1,
                    color: Color.fromARGB(255, 60, 137, 199)),
                ViewStateBuilder(
                  viewModel: vm,
                  loading: const CircularProgressIndicator(),
                  errorBuilder: (context, _) => Text(l10n.tenantsLoadError),
                  builder: (context) {
                    if (vm.tenants.isEmpty) return Text(l10n.tenantsNone);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.tenantsCount(vm.tenants.length),
                            style: _style),
                        for (final tenant in vm.tenants)
                          Text(tenant.fullname ?? '', style: _style),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
