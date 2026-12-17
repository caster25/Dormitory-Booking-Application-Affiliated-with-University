import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/security/field_cipher.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:flutter/widgets.dart';

enum EditProfileIssue { noChanges, incomplete, invalidPhone }

class EditProfileViewModel extends BaseViewModel {
  EditProfileViewModel(this.userId, {FirestoreServiceUser? dataSource})
      : _dataSource = dataSource ?? FirestoreServiceUser();

  final String userId;
  final FirestoreServiceUser _dataSource;

  final username = TextEditingController();
  final fullname = TextEditingController();
  final phone = TextEditingController();

  bool userFound = true;
  String _originalUsername = '';
  String _originalFullname = '';
  String _originalPhone = '';

  @override
  Future<void> onInit() => load(() async {
        final doc = await _dataSource.getUserData(userId);
        final data = doc.data() as Map<String, dynamic>?;
        if (data == null) {
          userFound = false;
          return;
        }
        _originalUsername = data['username'] ?? '';
        _originalFullname = data['fullname'] ?? '';
        _originalPhone = FieldCipher.instance
                .decrypt(data['numphone'], field: EncryptedFields.phone) ??
            '';
        username.text = _originalUsername;
        fullname.text = _originalFullname;
        phone.text = _originalPhone;
      });

  EditProfileIssue? validate() {
    final changed = username.text != _originalUsername ||
        fullname.text != _originalFullname ||
        phone.text != _originalPhone;
    if (!changed) return EditProfileIssue.noChanges;
    if (username.text.isEmpty || fullname.text.isEmpty || phone.text.isEmpty) {
      return EditProfileIssue.incomplete;
    }
    if (phone.text.length != 10) return EditProfileIssue.invalidPhone;
    return null;
  }

  Future<void> save() => runBusy(() => _dataSource.updateProfile(
        userId,
        username: username.text,
        fullname: fullname.text,
        phone: phone.text,
      ));

  @override
  void dispose() {
    username.dispose();
    fullname.dispose();
    phone.dispose();
    super.dispose();
  }
}
