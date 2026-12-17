import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/features/admin/domain/entities/issue.dart';

/// DTO: แปลงเอกสาร `issues/{id}` จาก Firestore เป็น [Issue]
class IssueModel extends Issue {
  const IssueModel({
    required super.id,
    required super.title,
    required super.description,
    required super.fullname,
    required super.username,
    required super.role,
    required super.userId,
    required super.submittedAt,
    required super.imageUrls,
  });

  factory IssueModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const {};
    final timestamp = data['timestamp'];
    return IssueModel(
      id: doc.id,
      title: '${data['issue'] ?? ''}',
      description: '${data['description'] ?? ''}',
      fullname: '${data['fullname'] ?? ''}',
      username: '${data['username'] ?? ''}',
      role: '${data['role'] ?? ''}',
      userId: '${data['userId'] ?? ''}',
      submittedAt: timestamp is Timestamp ? timestamp.toDate() : null,
      imageUrls: List<String>.from(data['images'] ?? const []),
    );
  }
}
