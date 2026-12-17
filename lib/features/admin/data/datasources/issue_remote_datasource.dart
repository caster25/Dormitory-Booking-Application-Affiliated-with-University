import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/features/admin/data/models/issue_model.dart';

class IssueRemoteDataSource {
  IssueRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  Stream<List<IssueModel>> watchIssues() {
    return _firestore.collection('issues').snapshots().map(
          (snapshot) => snapshot.docs.map(IssueModel.fromFirestore).toList(),
        );
  }
}
