import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EditLocationViewModel extends BaseViewModel {
  EditLocationViewModel(this.location);

  /// Updated silently while the camera moves; the map redraws itself.
  LatLng location;

  void moveTo(LatLng value) => location = value;
}
