import 'dart:io';

import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/settings/data/datasources/issue_report_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';

class SubmitIssueViewModel extends BaseViewModel {
  SubmitIssueViewModel({
    IssueReportDataSource? dataSource,
    FirebaseAuth? auth,
    ImagePicker? picker,
  })  : _dataSource = dataSource ?? IssueReportDataSource(),
        _auth = auth ?? FirebaseAuth.instance,
        _picker = picker ?? ImagePicker();

  final IssueReportDataSource _dataSource;
  final FirebaseAuth _auth;
  final ImagePicker _picker;

  final issue = TextEditingController();
  final description = TextEditingController();
  List<File> images = [];

  Future<void> pickImages() async {
    final picked = await _picker.pickMultiImage();
    if (picked.isEmpty) return;
    images = [...images, ...picked.map((x) => File(x.path))];
    notifyListeners();
  }

  void removeImage(int index) {
    images = [...images]..removeAt(index);
    notifyListeners();
  }

  /// Returns false when nobody is signed in.
  Future<bool> submit() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return false;
    await runBusy(() => _dataSource.submit(
          userId: uid,
          issue: issue.text,
          description: description.text,
          images: images,
        ));
    issue.clear();
    description.clear();
    images = [];
    notifyListeners();
    return true;
  }

  @override
  void dispose() {
    issue.dispose();
    description.dispose();
    super.dispose();
  }
}
