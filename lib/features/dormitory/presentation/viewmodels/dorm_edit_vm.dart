import 'dart:io';

import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';

enum DormEditCheck { invalid, noChanges, ready }

class DormEditViewModel extends BaseViewModel {
  DormEditViewModel(
    this.dormId,
    Map<String, dynamic> dormitory, {
    FirebaseServiceDorm? dormService,
    ImagePicker? picker,
  })  : _dorms = dormService ?? FirebaseServiceDorm(),
        _picker = picker ?? ImagePicker() {
    String text(String key) => dormitory[key]?.toString() ?? '';
    String number(String key) => dormitory[key]?.toString() ?? '0';
    name.text = text('name');
    address.text = text('address');
    price.text = number('price');
    availableRooms.text = number('availableRooms');
    totalRooms.text = number('totalRooms');
    occupants.text = text('occupants');
    electricityRate.text = number('electricityRate');
    waterRate.text = number('waterRate');
    furnitureFee.text = number('furnitureFee');
    securityDeposit.text = number('securityDeposit');
    equipment.text = text('equipment');
    rule.text = text('rule');
    contact.text = text('contaxt');
    roomType = dormitory['roomType'] as String?;
    dormType = dormitory['dormType'] as String?;
    location = LatLng(
      (dormitory['latitude'] as num?)?.toDouble() ?? 0,
      (dormitory['longitude'] as num?)?.toDouble() ?? 0,
    );
    imageUrls = List<String>.from(dormitory['imageUrl'] ?? const []);
  }

  final String dormId;
  final FirebaseServiceDorm _dorms;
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
  final furnitureFee = TextEditingController();
  final securityDeposit = TextEditingController();
  final equipment = TextEditingController();
  final rule = TextEditingController();
  final contact = TextEditingController();

  List<TextEditingController> get _controllers => [
        name,
        address,
        price,
        availableRooms,
        totalRooms,
        occupants,
        electricityRate,
        waterRate,
        furnitureFee,
        securityDeposit,
        equipment,
        rule,
        contact,
      ];

  String? roomType;
  String? dormType;
  late LatLng location;
  late List<String> imageUrls;
  List<File> newImages = [];

  Map<String, dynamic>? _current;
  Map<String, dynamic>? _pending;

  @override
  Future<void> onInit() => load(() async {
        _current = await _dorms.getDormitory(dormId);
        final urls = _current?['imageUrl'];
        if (urls != null) imageUrls = List<String>.from(urls);
      });

  void setRoomType(String? value) {
    roomType = value;
    notifyListeners();
  }

  void setDormType(String? value) {
    dormType = value;
    notifyListeners();
  }

  void setLocation(LatLng value) {
    location = value;
    notifyListeners();
  }

  Future<void> pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;
    newImages = [...newImages, File(image.path)];
    notifyListeners();
  }

  void removeImageUrl(int index) {
    imageUrls = [...imageUrls]..removeAt(index);
    notifyListeners();
  }

  void removeNewImage(int index) {
    newImages = [...newImages]..removeAt(index);
    notifyListeners();
  }

  Map<String, dynamic> _formData() => {
        'name': name.text,
        'price': int.parse(price.text.trim()),
        'availableRooms': int.parse(availableRooms.text.trim()),
        'roomType': roomType,
        'dormType': dormType,
        'totalRooms': int.parse(totalRooms.text.trim()),
        'occupants': occupants.text,
        'electricityRate': int.parse(electricityRate.text.trim()),
        'waterRate': int.parse(waterRate.text.trim()),
        'furnitureFee': int.parse(furnitureFee.text.trim()),
        'securityDeposit': int.parse(securityDeposit.text.trim()),
        'equipment': equipment.text,
        'latitude': location.latitude,
        'longitude': location.longitude,
        'address': address.text,
        'rule': rule.text,
        'contaxt': contact.text,
      };

  /// Validates the form and works out whether anything changed.
  DormEditCheck check() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return DormEditCheck.invalid;
    }
    final data = _formData();
    final current = _current ?? const {};
    final changed = newImages.isNotEmpty ||
        !listEquals(List<String>.from(current['imageUrl'] ?? const []),
            imageUrls) ||
        data.entries.any((e) => current[e.key] != e.value);
    _pending = changed ? data : null;
    return changed ? DormEditCheck.ready : DormEditCheck.noChanges;
  }

  Future<void> save() => runBusy(() async {
        final data = _pending ?? _formData();
        final urls = [...imageUrls];
        for (final image in newImages) {
          final url = await _dorms.uploadDormImage(image);
          if (url.isNotEmpty) urls.add(url);
        }
        await _dorms.updateDormitory(dormId, {...data, 'imageUrl': urls});
        imageUrls = urls;
        newImages = [];
        _pending = null;
      });

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }
}
