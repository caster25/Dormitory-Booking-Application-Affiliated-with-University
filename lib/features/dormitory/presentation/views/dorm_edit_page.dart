import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/dorm_edit_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/views/edit_location_page.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_form_fields.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/edit_image_picker_row.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DormitoryEditDetailsScreen extends BasePage<DormEditViewModel> {
  const DormitoryEditDetailsScreen({
    super.key,
    required this.dormitory,
    required this.dormitoryId,
  });

  final Map<String, dynamic> dormitory;
  final String dormitoryId;

  @override
  DormEditViewModel createViewModel(BuildContext context) =>
      DormEditViewModel(dormitoryId, dormitory);

  @override
  Widget buildContent(BuildContext context, DormEditViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildCustomAppBar(
        title: l10n.dormEditTitle,
        context: context,
        onSave: () => _save(context, vm),
      ),
      body: ViewStateBuilder(
        viewModel: vm,
        builder: (context) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: vm.formKey,
            child: Column(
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
                    label: l10n.fieldFurnitureFee,
                    controller: vm.furnitureFee,
                    isNumber: true),
                DormTextField(
                    label: l10n.labelSecurityDeposit,
                    controller: vm.securityDeposit,
                    isNumber: true),
                DormTextField(
                    label: l10n.labelRules, controller: vm.rule, maxLines: null),
                DormTextField(label: l10n.fieldContact, controller: vm.contact),
                DormTextField(
                    label: l10n.fieldEquipment,
                    controller: vm.equipment,
                    maxLines: 5),
                ElevatedButton(
                  onPressed: () => _editLocation(context, vm),
                  child: Text(l10n.editPin),
                ),
                const SizedBox(height: 16),
                Text(l10n.dormImagesTitle,
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                EditImageRow(
                  imageUrls: vm.imageUrls,
                  newImages: vm.newImages,
                  onDeleteUrl: vm.removeImageUrl,
                  onDeleteFile: vm.removeNewImage,
                ),
                ElevatedButton(
                  onPressed: vm.pickImage,
                  child: Text(l10n.dormAddImage),
                ),
                if (vm.isBusy)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _editLocation(BuildContext context, DormEditViewModel vm) async {
    final newLocation = await Navigator.push<LatLng>(
      context,
      MaterialPageRoute(
        builder: (_) => EditLocationScreen(initialLocation: vm.location),
      ),
    );
    if (newLocation != null) vm.setLocation(newLocation);
  }

  Future<void> _save(BuildContext context, DormEditViewModel vm) async {
    if (vm.isBusy) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    switch (vm.check()) {
      case DormEditCheck.invalid:
        return;
      case DormEditCheck.noChanges:
        messenger.showSnackBar(SnackBar(content: Text(l10n.dormEditNoChanges)));
        return;
      case DormEditCheck.ready:
        break;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.dormEditConfirmTitle),
        content: Text(l10n.dormEditConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.commonConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await vm.save();
    } catch (e) {
      debugPrint('updateDormitory: $e');
      messenger.showSnackBar(SnackBar(content: Text(l10n.dormEditSaveError)));
      return;
    }
    messenger.showSnackBar(SnackBar(content: Text(l10n.dormEditSaved)));
    navigator.pop();
  }
}
