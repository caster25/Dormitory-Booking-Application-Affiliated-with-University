import 'package:dorm_app/core/security/field_cipher.dart';

class UserProfile {
  String? idusers;
  String? email;
  String? username;
  String? fullname;
  String? numphone;
  String? role;
  String? profilePictureURL;
  String? bookedDormitory; // เพิ่มฟิลด์ bookedDormitory
  String? currentDormitoryId; // เพิ่มฟิลด์ currentDormitoryId
  List<String> favorites; 
  String? isStaying; 

  UserProfile({
    this.idusers,
    this.email,
    this.username,
    this.fullname,
    this.numphone,
    this.role,
    this.profilePictureURL,
    this.bookedDormitory,
    this.currentDormitoryId,
    List<String>? favorites,
    this.isStaying,
  }) : favorites = favorites ?? []; // กำหนดค่า favorites เป็นลิสต์ว่างถ้าไม่มีค่า

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      idusers: map['iduser'] as String?, // ตรวจสอบการตั้งชื่อให้ตรงกัน
      email: map['email'] as String?,
      username: map['username'] as String?,
      fullname: map['fullname'] as String?,
      numphone: FieldCipher.instance.decrypt(map['numphone'], field: EncryptedFields.phone),
      role: map['role'] as String?,
      profilePictureURL: map['profilePictureURL'] as String?,
      bookedDormitory: map['bookedDormitory'] as String?, // เพิ่มการดึงค่า bookedDormitory
      currentDormitoryId: map['currentDormitoryId'] as String?, // เพิ่มการดึงค่า currentDormitoryId
      favorites: List<String>.from(map['favorites'] ?? []), // ดึงค่าฟิลด์ favorites
      isStaying: map['isStaying'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'iduser': idusers,
      'email': email,
      'username': username,
      'fullname': fullname,
      'numphone': FieldCipher.instance.encrypt(numphone, field: EncryptedFields.phone),
      'role': role,
      'profilePictureURL': profilePictureURL,
      'bookedDormitory': bookedDormitory,
      'currentDormitoryId': currentDormitoryId,
      'favorites': favorites,
      'isStaying': isStaying,
    };
  }
}
