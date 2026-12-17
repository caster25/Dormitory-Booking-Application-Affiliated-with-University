/// ปัญหาที่ผู้ใช้/เจ้าของหอแจ้งเข้ามา (Pure Dart — ไม่ผูกกับ Firestore)
class Issue {
  const Issue({
    required this.id,
    required this.title,
    required this.description,
    required this.fullname,
    required this.username,
    required this.role,
    required this.userId,
    required this.submittedAt,
    required this.imageUrls,
  });

  final String id;
  final String title;
  final String description;
  final String fullname;
  final String username;
  final String role;
  final String userId;
  final DateTime? submittedAt;
  final List<String> imageUrls;
}
