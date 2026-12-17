import 'dart:io';

import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';

enum DormFormError { noImages, uploadFailed, notLoggedIn }

class DormFormException implements Exception {
  const DormFormException(this.reason);
  final DormFormError reason;
}

class DormFormViewModel extends BaseViewModel {
  DormFormViewModel({
    FirebaseServiceDorm? dormService,
    FirebaseAuth? auth,
    ImagePicker? picker,
  })  : _dorms = dormService ?? FirebaseServiceDorm(),
        _auth = auth ?? FirebaseAuth.instance,
        _picker = picker ?? ImagePicker();

  static const welcomeMessage = 'ยินดีต้อนรับสู่ห้องสนทนาของหอพักนี้!';

  final FirebaseServiceDorm _dorms;
  final FirebaseAuth _auth;
  final ImagePicker _picker;

  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final address = TextEditingController();
  final price = TextEditingController();
  final availableRooms = TextEditingController();
  final totalRooms = TextEditingController();
  final occupants = TextEditingController();
  final electricityRate = TextEditingController();
  final waterRate = TextEditingController();
  final securityDeposit = TextEditingController();
  final equipment = TextEditingController();
  final rule = TextEditingController();

  List<TextEditingController> get _controllers => [
        name,
        address,
        price,
        availableRooms,
        totalRooms,
        occupants,
        electricityRate,
        waterRate,
        securityDeposit,
        equipment,
        rule,
      ];

  List<File> images = [];
  LatLng location = const LatLng(0, 0);
  String? roomType;
  String? dormType;

  Future<void> pickImages() async {
    final picked = await _picker.pickMultiImage();
    if (picked.isEmpty) return;
    images = [...images, ...picked.map((f) => File(f.path))];
    notifyListeners();
  }

  void setImages(List<File> value) {
    images = value;
    notifyListeners();
  }

  void setLocation(LatLng value) {
    location = value;
    notifyListeners();
  }

  void setRoomType(String? value) {
    roomType = value;
    notifyListeners();
  }

  void setDormType(String? value) {
    dormType = value;
    notifyListeners();
  }

  /// Returns false when the form is invalid; throws [DormFormException].
  Future<bool> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return false;
    if (images.isEmpty) throw const DormFormException(DormFormError.noImages);
    final user = _auth.currentUser;
    if (user == null) {
      throw const DormFormException(DormFormError.notLoggedIn);
    }

    await runBusy(() async {
      final urls = <String>[];
      for (final image in images) {
        final url = await _dorms.uploadDormImage(image);
        if (url.isNotEmpty) urls.add(url);
      }
      if (urls.isEmpty) {
        throw const DormFormException(DormFormError.uploadFailed);
      }

      await _dorms.createDormitory(
        ownerId: user.uid,
        welcomeMessage: welcomeMessage,
        data: {
          'name': name.text,
          'price': int.parse(price.text),
          'availableRooms': int.parse(availableRooms.text),
          'totalRooms': int.parse(totalRooms.text),
          'roomType': roomType,
          'dormType': dormType,
          'occupants': occupants.text,
          'electricityRate': int.parse(electricityRate.text),
          'waterRate': int.parse(waterRate.text),
          'securityDeposit': int.parse(securityDeposit.text),
          'equipment': equipment.text,
          'rule': rule.text,
          'imageUrl': urls,
          'latitude': location.latitude,
          'longitude': location.longitude,
          'address': address.text,
        },
      );
    });
    return true;
  }

  void reset() {
    for (final c in _controllers) {
      c.clear();
    }
    formKey.currentState?.reset();
    images = [];
    roomType = null;
    dormType = null;
    notifyListeners();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }
}
