import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/dorm_form_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/views/add_location_page.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_form_fields.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/image_picker_row.dart';
import 'package:flutter/material.dart';

class DormitoryFormScreen extends BasePage<DormFormViewModel> {
  const DormitoryFormScreen({super.key});

  @override
  DormFormViewModel createViewModel(BuildContext context) =>
      DormFormViewModel();

  @override
  Widget buildContent(BuildContext context, DormFormViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildAddDormitoryAppBar(
        context: context,
        title: l10n.dormAddTitle,
        onSubmit: () => _submit(context, vm),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: vm.formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DormTextField(label: l10n.labelDormName, controller: vm.name),
                DormTextField(label: l10n.labelAddress, controller: vm.address),
                DormTextField(
                    label: l10n.fieldPricePerTerm,
                    controller: vm.price,
                    isNumber: true),
                DormTextField(
                    label: l10n.labelAvailableRooms,
                    controller: vm.availableRooms,
                    isNumber: true),
                DormTextField(
                    label: l10n.labelTotalRooms,
                    controller: vm.totalRooms,
                    isNumber: true),
                DormTypeDropdown.room(
                    value: vm.roomType, onChanged: vm.setRoomType),
                DormTypeDropdown.dorm(
                    value: vm.dormType, onChanged: vm.setDormType),
                DormTextField(
                    label: l10n.fieldOccupantsPerRoom,
                    controller: vm.occupants),
                DormTextField(
                    label: l10n.fieldElectricityRate,
                    controller: vm.electricityRate,
                    isNumber: true),
                DormTextField(
                    label: l10n.fieldWaterRate,
                    controller: vm.waterRate,
                    isNumber: true),
                DormTextField(
                    label: l10n.labelSecurityDeposit,
                    controller: vm.securityDeposit,
                    isNumber: true),
                DormTextField(
                    label: l10n.fieldEquipment,
                    controller: vm.equipment,
                    maxLines: null),
                DormTextField(
                    label: l10n.labelRules, controller: vm.rule, maxLines: null),
                ImagePickerRow(
                  images: vm.images,
                  onPickImages: vm.pickImages,
                  onUpdateImages: vm.setImages,
                ),
                AddLocation(
                  initialLocation: vm.location,
                  onLocationChanged: vm.setLocation,
                ),
                if (vm.isBusy) const CircularProgressIndicator(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit(BuildContext context, DormFormViewModel vm) async {
    if (vm.isBusy) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    void snack(String text) =>
        messenger.showSnackBar(SnackBar(content: Text(text)));

    try {
      if (!await vm.submit()) return;
    } on DormFormException catch (e) {
      snack(switch (e.reason) {
        DormFormError.noImages => l10n.dormAddPickImages,
        DormFormError.notLoggedIn => l10n.dormAddLoginRequired,
        DormFormError.uploadFailed => l10n.dormImageUploadFailed,
      });
      return;
    } catch (e) {
      debugPrint('createDormitory: $e');
      snack(l10n.commonErrorWithDetail(e));
      return;
    }

    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.commonSuccess),
        content: Text(l10n.dormAddSuccess),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.commonOk),
          ),
        ],
      ),
    );
    vm.reset();
  }
}
