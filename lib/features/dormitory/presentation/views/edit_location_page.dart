import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/edit_location_vm.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EditLocationScreen extends BasePage<EditLocationViewModel> {
  const EditLocationScreen({super.key, required this.initialLocation});

  final LatLng initialLocation;

  @override
  EditLocationViewModel createViewModel(BuildContext context) =>
      EditLocationViewModel(initialLocation);

  @override
  Widget buildContent(BuildContext context, EditLocationViewModel vm) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.editPin),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () => Navigator.pop(context, vm.location),
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition:
                CameraPosition(target: initialLocation, zoom: 14),
            onCameraMove: (position) => vm.moveTo(position.target),
          ),
          const Center(
            child: Icon(Icons.location_pin, size: 50, color: Colors.red),
          ),
        ],
      ),
    );
  }
}
