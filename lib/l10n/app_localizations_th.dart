// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'AccommoEase';

  @override
  String get commonOk => 'ตกลง';

  @override
  String get commonCancel => 'ยกเลิก';

  @override
  String get commonConfirm => 'ยืนยัน';

  @override
  String get commonClose => 'ปิด';

  @override
  String get commonSave => 'บันทึก';

  @override
  String get commonDelete => 'ลบ';

  @override
  String get commonError => 'เกิดข้อผิดพลาด';

  @override
  String commonErrorWithDetail(Object error) {
    return 'เกิดข้อผิดพลาด: $error';
  }

  @override
  String get commonNoData => 'ไม่มีข้อมูล';

  @override
  String get commonNotFound => 'ไม่พบข้อมูล';

  @override
  String get commonLoadError => 'เกิดข้อผิดพลาดในการดึงข้อมูล';

  @override
  String get commonNoName => 'ไม่มีชื่อ';

  @override
  String get commonSuccess => 'สำเร็จ';

  @override
  String get commonNotice => 'แจ้งเตือน';

  @override
  String get commonUnknownUser => 'ไม่ทราบชื่อ';

  @override
  String get commonLoginRequired => 'กรุณาล็อกอินก่อน';

  @override
  String unitBaht(Object amount) {
    return '$amount บาท';
  }

  @override
  String unitBahtPerTerm(Object amount) {
    return '$amount บาท/เทอม';
  }

  @override
  String unitBahtPerUnit(Object amount) {
    return '$amount บาท/หน่วย';
  }

  @override
  String unitRooms(Object count) {
    return '$count ห้อง';
  }

  @override
  String unitPeople(Object count) {
    return '$count คน';
  }

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get languageTitle => 'เลือกภาษา';

  @override
  String get languageSystem => 'ตามระบบ';

  @override
  String get languageThai => 'ภาษาไทย';

  @override
  String get languageEnglish => 'English (อังกฤษ)';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String unitBahtPerMonth(Object amount) {
    return '$amount บาท/เดือน';
  }

  @override
  String get labelDormName => 'ชื่อหอพัก';

  @override
  String get labelAvailableRooms => 'จำนวนห้องว่าง';

  @override
  String get labelTotalRooms => 'จำนวนห้องทั้งหมด';

  @override
  String get labelPrice => 'ราคา';

  @override
  String get labelDormType => 'ประเภทหอพัก';

  @override
  String get labelRoomType => 'ประเภทห้อง';

  @override
  String get labelOccupants => 'จำนวนคนพัก';

  @override
  String get labelResidents => 'ผู้พักอาศัย';

  @override
  String get labelElectricity => 'ค่าไฟ';

  @override
  String get labelWater => 'ค่าน้ำ';

  @override
  String get labelSecurityDeposit => 'ค่าประกันความเสียหาย';

  @override
  String get labelDeposit => 'ค่ามัดจำ';

  @override
  String get labelMaintenanceFee => 'ค่าบำรุงรักษา';

  @override
  String get labelMonthlyRent => 'ค่ารายเดือน';

  @override
  String get labelFurnitureFee => 'ค่าบริการเฟอร์นิเจอร์';

  @override
  String get labelAddress => 'ที่อยู่';

  @override
  String get labelEquipment => 'อุปกรณ์ในห้อง';

  @override
  String get labelRules => 'กฎของหอพัก';

  @override
  String get labelContact => 'ช่องทางการติดต่อ';

  @override
  String get labelEmail => 'อีเมล';

  @override
  String get labelPhone => 'เบอร์โทร';

  @override
  String get labelRating => 'คะแนน';

  @override
  String get labelReview => 'รีวิว';

  @override
  String get labelDate => 'วันที่';

  @override
  String get labelUser => 'ผู้ใช้';

  @override
  String get labelTenants => 'ผู้เช่า';

  @override
  String get labelImages => 'รูปภาพ';

  @override
  String get roomTypeFan => 'ห้องพัดลม';

  @override
  String get roomTypeAir => 'ห้องแอร์';

  @override
  String get dormTypeMale => 'หอชาย';

  @override
  String get dormTypeFemale => 'หอหญิง';

  @override
  String get dormTypeMixed => 'หอรวม';

  @override
  String ratingOutOf5(Object rating) {
    return 'คะแนน $rating/5';
  }

  @override
  String get noReviewsYet => 'ยังไม่มีการรีวิว';

  @override
  String reviewCount(Object count) {
    return '($count รีวิว)';
  }

  @override
  String get reviewsTitle => 'รีวิว';

  @override
  String get loadingUsername => 'กำลังโหลดชื่อผู้ใช้...';

  @override
  String get anonymousUser => 'ผู้ใช้ไม่ระบุชื่อ';

  @override
  String get noImages => 'ไม่มีรูปภาพ';

  @override
  String get notSpecified => 'ไม่ระบุ';

  @override
  String get viewDetails => 'ดูรายละเอียด';

  @override
  String get dormDetailTitle => 'รายละเอียดหอพัก';

  @override
  String dormDetailTitleWithName(Object name) {
    return 'รายละเอียดหอพัก $name';
  }

  @override
  String get dormNotFound => 'ไม่พบข้อมูลหอพัก';

  @override
  String get dormLocationIncomplete => 'ข้อมูลหอพักนี้ยังไม่ครบถ้วน';

  @override
  String get dormNoDormitories => 'ยังไม่มีข้อมูลหอพัก';

  @override
  String get dormRecommended => 'หอพักที่แนะนำ';

  @override
  String dormOwnedCount(Object count) {
    return 'จำนวนหอพักที่คุณเป็นเจ้าของ: $count';
  }

  @override
  String get dormAddButton => 'เพิ่มหอพัก +';

  @override
  String get dormListTitle => 'รายการหอพัก';

  @override
  String get userNotFound => 'ไม่พบข้อมูลผู้ใช้';

  @override
  String get userLoadFailed => 'ไม่สามารถดึงข้อมูลผู้ใช้ได้';

  @override
  String get bookingRoomsFullTitle => 'ห้องพักเต็ม';

  @override
  String get bookingRoomsFullMessage => 'หอพักนี้ไม่มีห้องว่างแล้ว';

  @override
  String get bookingAlreadyBooked => 'คุณมีการจองหอพักแล้วไม่สามารถจองเพิ่มได้';

  @override
  String get bookingAlreadyStaying =>
      'คุณมีหอพักอยู่แล้ว ไม่สามารถทำการจองใหม่ได้';

  @override
  String get bookingConfirmTitle => 'จองหอพัก';

  @override
  String get bookingConfirmMessage => 'คุณต้องการจองหอพักนี้หรือไม่?';

  @override
  String get bookingRoomJustFilled => 'ขออภัย ห้องเพิ่งเต็มไปเมื่อสักครู่';

  @override
  String get bookingError => 'เกิดข้อผิดพลาดในการจองหอพัก';

  @override
  String get bookingSuccessTitle => 'การจองสำเร็จ';

  @override
  String get bookingSuccessMessage =>
      'คุณได้จองหอพักเรียบร้อยแล้ว\nรอการยืนยันจากเจ้าของหอพัก\nหรือทำการติดต่อกับเจ้าของหอพัก';

  @override
  String get fieldPricePerTerm => 'ราคาหอพัก (บาท/เทอม)';

  @override
  String get fieldOccupantsPerRoom => 'จำนวนคนพัก/ห้อง';

  @override
  String get fieldElectricityRate => 'ค่าไฟ (หน่วยละ)';

  @override
  String get fieldWaterRate => 'ค่าน้ำ (หน่วยละ)';

  @override
  String get fieldEquipment => 'อุปกรณ์ที่มีในห้องพัก';

  @override
  String get fieldFurnitureFee => 'ค่าเฟอร์นิเจอร์เพิ่มเติม';

  @override
  String get fieldContact => 'ช่องทางติดต่อ';

  @override
  String validateRequired(Object field) {
    return 'กรุณากรอก$field';
  }

  @override
  String get validateNumber => 'กรุณากรอกตัวเลขที่ถูกต้อง';

  @override
  String get validateSelectRoomType => 'กรุณาเลือกประเภทห้องพัก';

  @override
  String get validateSelectDormType => 'กรุณาเลือกประเภทหอพัก';

  @override
  String get dormAddPickImages => 'กรุณาเลือกรูปภาพ';

  @override
  String get dormAddSuccess => 'เพิ่มข้อมูลหอพักและสร้างห้องแชทเรียบร้อยแล้ว';

  @override
  String get dormAddLoginRequired => 'กรุณาล็อกอินก่อนเพิ่มหอพัก';

  @override
  String get dormEditTitle => 'แก้ไขข้อมูลหอพัก';

  @override
  String get dormEditNoChanges => 'ไม่มีการเปลี่ยนแปลงข้อมูล';

  @override
  String get dormEditConfirmTitle => 'ยืนยันการบันทึก';

  @override
  String get dormEditConfirmMessage =>
      'คุณแน่ใจหรือไม่ว่าต้องการบันทึกข้อมูลนี้?';

  @override
  String get dormEditSaved => 'ข้อมูลหอพักได้รับการอัปเดต';

  @override
  String get dormEditSaveError => 'เกิดข้อผิดพลาดในการบันทึกข้อมูล';

  @override
  String get dormImagesTitle => 'รูปภาพของหอพัก';

  @override
  String get dormAddImage => 'เพิ่มรูปภาพ';

  @override
  String get editPin => 'แก้ไขตำแหน่งหมุด';

  @override
  String get locationServiceDisabledTitle => 'ไม่สามารถเปิดบริการตำแหน่ง';

  @override
  String get locationServiceDisabledMessage =>
      'โปรดเปิดบริการตำแหน่งในการตั้งค่าอุปกรณ์ของคุณ';

  @override
  String get locationPermissionTitle => 'ขอสิทธิ์เข้าถึงตำแหน่ง';

  @override
  String get locationPermissionMessage =>
      'แอปนี้ต้องการเข้าถึงตำแหน่งของคุณเพื่อระบุตำแหน่งของหมุดในแผนที่ คุณต้องการอนุญาตหรือไม่?';

  @override
  String get locationDeny => 'ปฏิเสธ';

  @override
  String get locationAllow => 'อนุญาต';

  @override
  String get locationDeniedForeverTitle => 'ไม่สามารถเข้าถึงตำแหน่งได้';

  @override
  String get locationDeniedForeverMessage =>
      'คุณได้บล็อกการเข้าถึงตำแหน่ง หากต้องการเปิดใช้งาน โปรดไปที่การตั้งค่าและอนุญาตสิทธิ์ให้แอปนี้';

  @override
  String get locationOpenSettings => 'ไปที่การตั้งค่า';

  @override
  String get locationPermissionRequired => 'โปรดให้สิทธิ์เข้าถึงตำแหน่ง';

  @override
  String get searchHint => 'ค้นหาหอพัก';

  @override
  String get searchChooseFilter => 'เลือกการกรอง';

  @override
  String get searchFilterByPrice => 'กรองตามราคา';

  @override
  String get searchFilterByRating => 'กรองตามคะแนน';

  @override
  String get searchSortPriceDesc => 'เรียงตามราคา: สูงไปต่ำ';

  @override
  String get searchSortPriceAsc => 'เรียงตามราคา: ต่ำไปสูง';

  @override
  String get searchSortRatingDesc => 'เรียงตามคะแนน: สูงไปต่ำ';

  @override
  String get searchSortRatingAsc => 'เรียงตามคะแนน: ต่ำไปสูง';

  @override
  String get searchLoadError => 'เกิดข้อผิดพลาดในการโหลดหอพัก';

  @override
  String get searchEnterQuery => 'กรุณากรอกข้อมูลค้นหา';

  @override
  String get searchNoResults => 'ไม่พบหอพักที่ตรงตามเงื่อนไข';

  @override
  String get favoritesTitle => 'หอพักที่ถูกใจ';

  @override
  String get favoritesEmpty => 'ไม่มีหอพักที่ถูกใจ';

  @override
  String get tenantsLoadError => 'เกิดข้อผิดพลาดในการดึงข้อมูลผู้เช่า';

  @override
  String get tenantsNone => 'ไม่มีผู้เช่า';

  @override
  String tenantsCount(Object count) {
    return 'ผู้เช่า ($count คน):';
  }

  @override
  String get tooltipTenants => 'ผู้เช่า';

  @override
  String get tooltipBookings => 'ผู้จอง';

  @override
  String get tooltipAllChats => 'แชททั้งหมด';

  @override
  String reviewDormRating(Object rating) {
    return 'รีวิวหอพัก: คะแนน $rating';
  }

  @override
  String usersLoadError(Object error) {
    return 'เกิดข้อผิดพลาดในการดึงข้อมูลผู้ใช้: $error';
  }

  @override
  String get pickImages => 'เลือกรูปภาพ';

  @override
  String get dormAddTitle => 'เพิ่มหอพัก';

  @override
  String get dormImageUploadFailed => 'อัปโหลดรูปภาพไม่สำเร็จ';

  @override
  String get dormAddConfirmTitle => 'ยืนยันการเพิ่มข้อมูล';

  @override
  String get dormAddConfirmMessage => 'คุณแน่ใจหรือไม่ว่าจะเพิ่มข้อมูลนี้?';

  @override
  String get navHome => 'หน้าแรก';

  @override
  String get navDormitories => 'หอพัก';

  @override
  String get navDormList => 'รายการหอพัก';

  @override
  String get navProfile => 'ข้อมูลส่วนตัว';

  @override
  String get imageLoadFailed => 'ไม่สามารถโหลดภาพได้';

  @override
  String get exitAppTitle => 'ยืนยันการออกจากแอป';

  @override
  String get exitAppMessage => 'คุณต้องการออกจากแอปหรือไม่?';

  @override
  String get exitAppConfirm => 'ออกจากแอป';

  @override
  String get logout => 'ออกจากระบบ';

  @override
  String get logoutConfirmTitle => 'ยืนยันการออกจากระบบ';

  @override
  String get logoutConfirmMessage => 'คุณแน่ใจว่าต้องการออกจากระบบหรือไม่?';

  @override
  String get commonYes => 'ใช่';

  @override
  String get commonNo => 'ไม่';

  @override
  String get passwordRequired => 'กรุณากรอกรหัสผ่าน';

  @override
  String passwordTooShort(Object min) {
    return 'รหัสผ่านต้องมีความยาวอย่างน้อย $min ตัวอักษร';
  }

  @override
  String get profileNoFullname => 'ไม่ได้ระบุชื่อ';

  @override
  String get profileNoUsername => 'ไม่มีชื่อผู้ใช้';

  @override
  String get profileNoPhone => 'ไม่มีเบอร์โทร';

  @override
  String get profilePhotoConfirmTitle => 'ยืนยันการเปลี่ยนรูปโปรไฟล์';

  @override
  String get profilePhotoConfirmMessage => 'คุณแน่ใจว่าจะเปลี่ยนรูปโปรไฟล์?';

  @override
  String get profilePhotoUploadFailed => 'อัปโหลดรูปโปรไฟล์ไม่สำเร็จ';

  @override
  String get profileEdit => 'แก้ไขข้อมูล';

  @override
  String get profileEditTitle => 'แก้ไขข้อมูลส่วนตัว';

  @override
  String get profileUsername => 'ชื่อโปรไฟล์';

  @override
  String get profileFullname => 'ชื่อ-นามสกุล';

  @override
  String get profileFullnameHint => 'กรอกชื่อ-นามสกุล';

  @override
  String get profilePhoneHint => 'กรอกเบอร์โทรใหม่';

  @override
  String get profileIncomplete => 'กรุณากรอกข้อมูลให้ครบถ้วน';

  @override
  String get profileInvalidPhone => 'กรุณากรอกเบอร์โทร 10 หลัก';

  @override
  String get profileSaveConfirmTitle => 'ยืนยันการเปลี่ยนแปลงข้อมูล';

  @override
  String get profileSaveConfirmMessage =>
      'คุณแน่ใจว่าต้องการบันทึกการเปลี่ยนแปลงข้อมูลนี้?';

  @override
  String get profileSaved => 'ข้อมูลได้รับการอัปเดตแล้ว';

  @override
  String get menuMyDormDetails => 'รายละเอียดหอพักของคุณ';

  @override
  String get menuMyDorm => 'หอพักของคุณ';

  @override
  String get menuReportIssue => 'แจ้งระบบต่างๆ';

  @override
  String get accountInfoTitle => 'ข้อมูลบัญชี';

  @override
  String get changePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get passwordCurrent => 'รหัสผ่านเดิม';

  @override
  String get passwordNew => 'รหัสผ่านใหม่';

  @override
  String get passwordConfirmNew => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get passwordSameAsOld => 'รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสเดิม';

  @override
  String get passwordMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get passwordChanged => 'เปลี่ยนรหัสผ่านสำเร็จ';

  @override
  String get passwordWrongCurrent => 'รหัสผ่านเดิมไม่ถูกต้อง';

  @override
  String get passwordWeak => 'รหัสผ่านใหม่คาดเดาง่ายเกินไป';

  @override
  String get authTooManyRequests => 'ลองผิดหลายครั้งเกินไป กรุณารอสักครู่';

  @override
  String get settingsTheme => 'ธีม';

  @override
  String get themeDarkMode => 'โหมดมืด';

  @override
  String get aboutTitle => 'เกี่ยวกับเรา';

  @override
  String get aboutAppTitle => 'เกี่ยวกับแอปของเรา';

  @override
  String get aboutAppBody =>
      'แอปของเราถูกสร้างขึ้นเพื่อช่วยนักศึกษาในการจองหอพักในมหาวิทยาลัยโดยง่ายและสะดวก เรามีความมุ่งมั่นในการให้บริการที่ดีที่สุดแก่ผู้ใช้';

  @override
  String get aboutVisionTitle => 'วิสัยทัศน์และพันธกิจ';

  @override
  String get aboutVisionBody =>
      'วิสัยทัศน์ของเราคือการทำให้การจองหอพักเป็นเรื่องง่ายและสะดวกสำหรับนักศึกษา โดยการให้บริการที่มีคุณภาพและตอบสนองความต้องการของผู้ใช้';

  @override
  String get aboutFeaturesTitle => 'ฟีเจอร์หลักของแอป';

  @override
  String get aboutFeaturesBody =>
      '• ค้นหาหอพักที่ตรงกับความต้องการ\n• การจองหอพักออนไลน์\n• การจัดการข้อมูลหอพัก\n• การติดต่อผู้ดูแลหอพักได้โดยตรง';

  @override
  String get aboutTeamTitle => 'ทีมงานของเรา';

  @override
  String get aboutTeamBody =>
      'ทีมพัฒนาแอปของเราประกอบด้วยนักพัฒนาที่มีประสบการณ์และทีมออกแบบที่ทุ่มเทในการสร้างประสบการณ์ที่ดีที่สุดสำหรับผู้ใช้';

  @override
  String get aboutContactTitle => 'ติดต่อเรา';

  @override
  String get aboutContactBody =>
      '• อีเมล: support@dormapp.com\n• เบอร์โทร: 123-456-7890\n• ติดตามเราบนโซเชียลมีเดีย: Facebook, Twitter, Instagram';

  @override
  String get issueType => 'ประเภทปัญหา';

  @override
  String get issueDescription => 'รายละเอียด';

  @override
  String get issueAttachImages => 'แนบรูปภาพ';

  @override
  String get issueSubmit => 'ส่งปัญหา';

  @override
  String get issueSubmitted => 'ส่งปัญหาเรียบร้อยแล้ว';

  @override
  String get notificationsTitle => 'การแจ้งเตือน';

  @override
  String get notificationsEmpty => 'ไม่มีการแจ้งเตือน';

  @override
  String get notificationNewBooking => 'มีการจองใหม่';

  @override
  String get notificationCancellation => 'มีการยกเลิกการจอง';

  @override
  String get notificationConfirmed => 'การจองสำเร็จ';

  @override
  String get notificationRejected => 'การจองถูกปฏิเสธ';

  @override
  String get labelTime => 'เวลา';

  @override
  String get timeJustNow => 'เพิ่งเกิดขึ้น';

  @override
  String timeDaysAgo(int count) {
    return '$count วันก่อน';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count ชั่วโมงก่อน';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count นาทีที่แล้ว';
  }

  @override
  String get bookingErrorDormNotFound => 'หอพักไม่พบหรือไม่มีอยู่';

  @override
  String get bookingErrorUserNotInBookings => 'ไม่พบผู้ใช้ในรายการจอง';

  @override
  String get bookingAcceptTitle => 'ยืนยันการจอง';

  @override
  String get bookingAcceptMessage =>
      'คุณแน่ใจว่าต้องการรับผู้เช่ารายนี้หรือไม่?';

  @override
  String get bookingAccepted => 'การจองสำเร็จและคุณได้ย้ายเข้าหอพักแล้ว';

  @override
  String get bookingRejectTitle => 'ยืนยันการปฏิเสธการจอง';

  @override
  String get bookingRejectMessage =>
      'คุณแน่ใจว่าต้องการปฏิเสธผู้เช่ารายนี้หรือไม่?';

  @override
  String get bookingReject => 'ปฏิเสธ';

  @override
  String get bookingRejected => 'ปฏิเสธการจองเรียบร้อยแล้ว';

  @override
  String get bookingRejectError => 'เกิดข้อผิดพลาดในการปฏิเสธการจอง';

  @override
  String get bookingListTitle => 'รายชื่อผู้จอง';

  @override
  String get bookingListEmpty => 'ไม่มีการจอง';

  @override
  String get bookingNoEmail => 'ไม่มีอีเมล';

  @override
  String get bookingNoPhone => 'ไม่มีเบอร์';

  @override
  String get bookingAcceptButton => 'ยืนยันการเข้าหอพัก';

  @override
  String get bookingRejectButton => 'ปฏิเสธการจอง';

  @override
  String get chatOpen => 'เปิดการสนทนา';

  @override
  String get myBookingTitle => 'หอพักที่คุณจองไว้';

  @override
  String get myBookingNone => 'คุณยังไม่ได้จองหอพักใด ๆ';

  @override
  String get myBookingCancel => 'ยกเลิกการจอง';

  @override
  String get chatWithOwner => 'คุยกับเจ้าของหอพัก';

  @override
  String get myBookingCancelTitle => 'ยืนยันการยกเลิก';

  @override
  String get myBookingCancelMessage => 'แน่ใจหรือไม่ว่าต้องการยกเลิกการจอง';

  @override
  String get myBookingCancelled => 'ยกเลิกการจองหอพักเรียบร้อยแล้ว';

  @override
  String get tenantRemoveTitle => 'ยืนยันการลบ';

  @override
  String get tenantRemoveMessage => 'กรุณาใส่รหัสผ่านเพื่อยืนยันการลบผู้เช่า';

  @override
  String get labelPassword => 'รหัสผ่าน';

  @override
  String get tenantRemoved => 'ลบผู้เช่าสำเร็จ';

  @override
  String get passwordIncorrect => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get tenantListTitle => 'รายชื่อผู้เช่า';

  @override
  String get tenantsNoneInDorm => 'ไม่มีผู้เช่าในหอพักนี้';

  @override
  String get chatMessageButton => 'ข้อความ';

  @override
  String get myDormTitle => 'รายละเอียดหอพักของคุณ';

  @override
  String get myDormCurrent => 'หอพักปัจจุบัน';

  @override
  String get myDormNone => 'ตอนนี้คุณไม่มีหอพัก';

  @override
  String get myDormInfo => 'ข้อมูลหอพักปัจจุบัน';

  @override
  String get chatOwnerButton => 'เข้าสู่การสนทนาเจ้าของหอพัก';

  @override
  String get chatGroupButton => 'เข้าสู่แชทกลุ่ม';

  @override
  String get reviewDorm => 'รีวิวหอพัก';

  @override
  String get reviewWrite => 'เขียนรีวิว';

  @override
  String get reviewHint => 'ป้อนรีวิวของคุณที่นี่';

  @override
  String get reviewSubmit => 'ส่งรีวิว';

  @override
  String get reviewSaveError => 'เกิดข้อผิดพลาดในการบันทึกรีวิว';

  @override
  String get reviewIncomplete => 'กรุณากรอกข้อความรีวิวและเลือกคะแนน';

  @override
  String get chatNoConversation => 'ยังไม่มีการสนทนาในห้องนี้';

  @override
  String get chatMessageMissing => 'ไม่พบข้อความนี้';

  @override
  String get chatNotOwnMessage => 'คุณลบได้เฉพาะข้อความของตัวเอง';

  @override
  String get chatLockedOtherDevice =>
      'ข้อความนี้เข้ารหัสไว้กับอุปกรณ์เครื่องอื่น';

  @override
  String get chatLockedDecrypting => 'กำลังถอดรหัส...';

  @override
  String get chatLockedFailed => 'ถอดรหัสไม่สำเร็จ';

  @override
  String get chatLockedEncrypted => 'ข้อความที่เข้ารหัส';

  @override
  String chatSendFailed(Object error) {
    return 'ส่งข้อความล้มเหลว: $error';
  }

  @override
  String get chatDeleteMessage => 'ลบข้อความ';

  @override
  String get chatMessageDeleted => 'ลบข้อความแล้ว';

  @override
  String chatDeleteFailed(Object error) {
    return 'ลบข้อความไม่สำเร็จ: $error';
  }

  @override
  String get chatGroupTitle => 'กลุ่มหอพัก';

  @override
  String get chatTenantTitle => 'ผู้เช่า';

  @override
  String get chatInputHint => 'พิมพ์ข้อความ...';

  @override
  String get chatEncryptedTooltip => 'ข้อความถูกเข้ารหัสแบบ end-to-end';

  @override
  String get chatNotEncryptedTooltip =>
      'ยังไม่เข้ารหัส (อีกฝั่งต้องอัปเดตแอปก่อน)';

  @override
  String get loginTitle => 'เข้าสู่ระบบ';

  @override
  String get register => 'สมัครสมาชิก';

  @override
  String get resetPassword => 'รีเซ็ตรหัสผ่าน';

  @override
  String get emailRequired => 'กรุณากรอกอีเมล';

  @override
  String get emailInvalid => 'กรอกรูปแบบอีเมลที่ถูกต้อง';

  @override
  String get emailHint => 'กรอกอีเมลของคุณ';

  @override
  String get passwordHint => 'กรอกรหัสผ่านของคุณ';

  @override
  String get resetPasswordSent => 'อีเมลรีเซ็ตรหัสผ่านถูกส่งไปแล้ว';

  @override
  String get loginInvalidCredentials => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get loginNoRole => 'ไม่พบข้อมูลประเภทผู้ใช้';

  @override
  String get loginNoRoute => 'ไม่พบหน้าสำหรับบัญชีนี้';

  @override
  String loginFailed(Object error) {
    return 'เข้าสู่ระบบไม่สำเร็จ: $error';
  }

  @override
  String get chooseRoleTitle => 'เลือกประเภทการใช้งาน';

  @override
  String get roleUser => 'ผู้ใช้งานทั่วไป';

  @override
  String get roleOwner => 'ผู้ให้บริการหอพัก';

  @override
  String get emailInUse => 'อีเมลนี้มีการใช้งานแล้ว กรุณาใช้อีเมลอื่น';

  @override
  String get termsPageTitle => 'เงื่อนไขและข้อตกลง';

  @override
  String get termsHeading => 'เงื่อนไขและข้อตกลงการใช้บริการ';

  @override
  String get terms1Title => '1. ข้อมูลหอพักที่ถูกต้อง';

  @override
  String get terms1Body =>
      '  1.1 ผู้ใช้จะต้องให้ข้อมูลเกี่ยวกับหอพักที่ถูกต้องและเป็นปัจจุบัน เช่น ชื่อหอพัก ที่อยู่หอพัก หมายเลขติดต่อ และเอกสารหลักฐานที่ยืนยันว่าผู้ใช้เป็นผู้ดูแลหอพักหรือได้รับอนุญาตในการจัดการหอพักนั้นๆ \n  1.2 ผู้ใช้ต้องรับรองว่าข้อมูลทั้งหมดที่ให้เป็นความจริงและไม่ได้มีเจตนาหลอกลวงหรือปกปิดข้อมูลที่สำคัญ';

  @override
  String get terms2Title => '2. การตรวจสอบข้อมูล';

  @override
  String get terms2Body =>
      '   2.1 บริษัทมีสิทธิ์ในการตรวจสอบความถูกต้องของข้อมูลที่ผู้ใช้ให้มา โดยอาจมีการตรวจสอบเอกสารหรือการติดต่อสอบถามเพิ่มเติมกับหน่วยงานที่เกี่ยวข้อง\n   2.2 หากพบว่ามีการให้ข้อมูลที่ไม่ถูกต้องหรือเป็นเท็จ บริษัทมีสิทธิ์ในการระงับบัญชีหอพักของผู้ใช้และดำเนินการตามกฏหมายที่เกี่ยวข้อง';

  @override
  String get terms3Title => '3. ข้อกำหนดทางกฎหมาย';

  @override
  String get terms3Body =>
      '   3.1 ผู้ใช้จะต้องปฏิบัติตามกฎหมายและข้อบังคับที่เกี่ยวข้องกับการจัดการหอพัก รวมถึงกฎหมายท้องถิ่นที่เกี่ยวกับการประกอบกิจการหอพัก \n   3.2 หากพบว่าผู้ใช้ให้ข้อมูลเท็จหรือหลอกลวง บริษัทมีสิทธิ์ที่จะดำเนินการทางกฎหมายเพื่อฟ้องร้องผู้ใช้ในฐานความผิดการให้ข้อมูลอันเป็นเท็จต่อเจ้าพนักงานตามมาตรา 137 ประมวลกฎหมายอาญา ซึ่งมีโทษจำคุกไม่เกินหกเดือน หรือปรับไม่เกินหนึ่งหมื่นบาท หรือทั้งจำทั้งปรับ \n   3.3 นอกจากนี้ บริษัทอาจดำเนินคดีเพื่อเรียกร้องค่าเสียหายที่เกิดขึ้นจากการกระทำดังกล่าว';

  @override
  String get terms4Title => '4. การยกเลิกหรือระงับบัญชี';

  @override
  String get terms4Body =>
      '   4.1 บริษัทสงวนสิทธิ์ในการยกเลิกหรือระงับบัญชีหอพักของผู้ใช้ทันทีหากพบว่าผู้ใช้ละเมิดเงื่อนไขและข้อกำหนดเหล่านี้\n   4.2 การยกเลิกหรือระงับบัญชีจะส่งผลให้ผู้ใช้ไม่สามารถเข้าถึงบริการที่เกี่ยวข้องทั้งหมด และข้อมูลที่เกี่ยวข้องกับบัญชีจะถูกระงับหรือถูกลบตามนโยบายของบริษัท';

  @override
  String get terms5Title => '5. การยอมรับเงื่อนไข';

  @override
  String get terms5Body =>
      '   5.1 การสมัครเปิดบัญชีหอพักถือว่าผู้ใช้ได้อ่านและยอมรับเงื่อนไขและข้อกำหนดทั้งหมดที่ระบุไว้ในเอกสารนี้';

  @override
  String get termsAccept => 'ยอมรับ';

  @override
  String get registerCheckForm => 'กรุณาตรวจสอบข้อมูลอีกครั้ง';

  @override
  String get registerAcceptTerms => 'คุณต้องยอมรับเงื่อนไขก่อนทำการลงทะเบียน';

  @override
  String get registerTitle => 'สร้างบัญชีใหม่';

  @override
  String get usernameRequired => 'กรุณากรอกชื่อผู้ใช้';

  @override
  String get labelUsername => 'ชื่อผู้ใช้';

  @override
  String get fullnameRequired => 'กรุณากรอกชื่อ-นามสกุล';

  @override
  String get phoneRequired => 'กรุณากรอกเบอร์โทร';

  @override
  String get phoneInvalid => 'รูปแบบเบอร์โทรไม่ถูกต้อง';

  @override
  String get emailFormatInvalid => 'รูปแบบอีเมลไม่ถูกต้อง';

  @override
  String get labelConfirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get registerButton => 'ลงทะเบียน';

  @override
  String get registerHaveAccount => 'มีบัญชีอยู่แล้ว? เข้าสู่ระบบ';

  @override
  String get adminSelectRole => 'เลือกประเภทผู้ใช้';

  @override
  String get adminUserList => 'รายชื่อผู้ใช้';

  @override
  String get adminOwnerList => 'รายชื่อเจ้าของหอพัก';

  @override
  String get adminUserDetails => 'รายละเอียดผู้ใช้';

  @override
  String get adminEditUser => 'แก้ไขข้อมูลผู้ใช้';

  @override
  String get adminUserUpdated => 'แก้ไขข้อมูลสำเร็จ';

  @override
  String get adminDeleteUserTitle => 'ยืนยันการลบ';

  @override
  String get adminDeleteUserMessage => 'คุณแน่ใจหรือไม่ว่าต้องการลบผู้ใช้นี้?';

  @override
  String get adminUserDeleted => 'ลบผู้ใช้เรียบร้อยแล้ว';

  @override
  String adminUserDeleteError(Object error) {
    return 'ลบผู้ใช้ไม่สำเร็จ: $error';
  }

  @override
  String get adminNoUsers => 'ไม่พบผู้ใช้';

  @override
  String get adminNoOwners => 'ไม่พบเจ้าของหอพัก';

  @override
  String get labelRole => 'ประเภทผู้ใช้';

  @override
  String get labelName => 'ชื่อ';

  @override
  String get issuesTitle => 'ปัญหาที่ได้รับแจ้ง';

  @override
  String get issueDetailsTitle => 'รายละเอียดปัญหา';

  @override
  String get issueNone => 'ยังไม่มีการแจ้งปัญหา';

  @override
  String get issueLabel => 'ปัญหา';

  @override
  String get issueSubmittedBy => 'แจ้งโดย';

  @override
  String get issueSubmittedOn => 'แจ้งเมื่อ';

  @override
  String get labelUserId => 'รหัสผู้ใช้';

  @override
  String get issueAttachedImages => 'รูปภาพที่แนบ';

  @override
  String get issueNoImages => 'ไม่มีรูปภาพแนบ';

  @override
  String get selectItemHint => 'เลือกรายการทางซ้ายเพื่อดูรายละเอียด';
}
