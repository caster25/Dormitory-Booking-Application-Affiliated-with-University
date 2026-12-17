import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_th.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('th')
  ];

  /// No description provided for @appName.
  ///
  /// In th, this message translates to:
  /// **'AccommoEase'**
  String get appName;

  /// No description provided for @commonOk.
  ///
  /// In th, this message translates to:
  /// **'ตกลง'**
  String get commonOk;

  /// No description provided for @commonCancel.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิก'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In th, this message translates to:
  /// **'ยืนยัน'**
  String get commonConfirm;

  /// No description provided for @commonClose.
  ///
  /// In th, this message translates to:
  /// **'ปิด'**
  String get commonClose;

  /// No description provided for @commonSave.
  ///
  /// In th, this message translates to:
  /// **'บันทึก'**
  String get commonSave;

  /// No description provided for @commonDelete.
  ///
  /// In th, this message translates to:
  /// **'ลบ'**
  String get commonDelete;

  /// No description provided for @commonError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาด'**
  String get commonError;

  /// No description provided for @commonErrorWithDetail.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาด: {error}'**
  String commonErrorWithDetail(Object error);

  /// No description provided for @commonNoData.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีข้อมูล'**
  String get commonNoData;

  /// No description provided for @commonNotFound.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบข้อมูล'**
  String get commonNotFound;

  /// No description provided for @commonLoadError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการดึงข้อมูล'**
  String get commonLoadError;

  /// No description provided for @commonNoName.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีชื่อ'**
  String get commonNoName;

  /// No description provided for @commonSuccess.
  ///
  /// In th, this message translates to:
  /// **'สำเร็จ'**
  String get commonSuccess;

  /// No description provided for @commonNotice.
  ///
  /// In th, this message translates to:
  /// **'แจ้งเตือน'**
  String get commonNotice;

  /// No description provided for @commonUnknownUser.
  ///
  /// In th, this message translates to:
  /// **'ไม่ทราบชื่อ'**
  String get commonUnknownUser;

  /// No description provided for @commonLoginRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณาล็อกอินก่อน'**
  String get commonLoginRequired;

  /// No description provided for @unitBaht.
  ///
  /// In th, this message translates to:
  /// **'{amount} บาท'**
  String unitBaht(Object amount);

  /// No description provided for @unitBahtPerTerm.
  ///
  /// In th, this message translates to:
  /// **'{amount} บาท/เทอม'**
  String unitBahtPerTerm(Object amount);

  /// No description provided for @unitBahtPerUnit.
  ///
  /// In th, this message translates to:
  /// **'{amount} บาท/หน่วย'**
  String unitBahtPerUnit(Object amount);

  /// No description provided for @unitRooms.
  ///
  /// In th, this message translates to:
  /// **'{count} ห้อง'**
  String unitRooms(Object count);

  /// No description provided for @unitPeople.
  ///
  /// In th, this message translates to:
  /// **'{count} คน'**
  String unitPeople(Object count);

  /// No description provided for @settingsTitle.
  ///
  /// In th, this message translates to:
  /// **'การตั้งค่า'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In th, this message translates to:
  /// **'ภาษา'**
  String get settingsLanguage;

  /// No description provided for @languageTitle.
  ///
  /// In th, this message translates to:
  /// **'เลือกภาษา'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In th, this message translates to:
  /// **'ตามระบบ'**
  String get languageSystem;

  /// No description provided for @languageThai.
  ///
  /// In th, this message translates to:
  /// **'ภาษาไทย'**
  String get languageThai;

  /// No description provided for @languageEnglish.
  ///
  /// In th, this message translates to:
  /// **'English (อังกฤษ)'**
  String get languageEnglish;

  /// No description provided for @labelValue.
  ///
  /// In th, this message translates to:
  /// **'{label}: {value}'**
  String labelValue(Object label, Object value);

  /// No description provided for @unitBahtPerMonth.
  ///
  /// In th, this message translates to:
  /// **'{amount} บาท/เดือน'**
  String unitBahtPerMonth(Object amount);

  /// No description provided for @labelDormName.
  ///
  /// In th, this message translates to:
  /// **'ชื่อหอพัก'**
  String get labelDormName;

  /// No description provided for @labelAvailableRooms.
  ///
  /// In th, this message translates to:
  /// **'จำนวนห้องว่าง'**
  String get labelAvailableRooms;

  /// No description provided for @labelTotalRooms.
  ///
  /// In th, this message translates to:
  /// **'จำนวนห้องทั้งหมด'**
  String get labelTotalRooms;

  /// No description provided for @labelPrice.
  ///
  /// In th, this message translates to:
  /// **'ราคา'**
  String get labelPrice;

  /// No description provided for @labelDormType.
  ///
  /// In th, this message translates to:
  /// **'ประเภทหอพัก'**
  String get labelDormType;

  /// No description provided for @labelRoomType.
  ///
  /// In th, this message translates to:
  /// **'ประเภทห้อง'**
  String get labelRoomType;

  /// No description provided for @labelOccupants.
  ///
  /// In th, this message translates to:
  /// **'จำนวนคนพัก'**
  String get labelOccupants;

  /// No description provided for @labelResidents.
  ///
  /// In th, this message translates to:
  /// **'ผู้พักอาศัย'**
  String get labelResidents;

  /// No description provided for @labelElectricity.
  ///
  /// In th, this message translates to:
  /// **'ค่าไฟ'**
  String get labelElectricity;

  /// No description provided for @labelWater.
  ///
  /// In th, this message translates to:
  /// **'ค่าน้ำ'**
  String get labelWater;

  /// No description provided for @labelSecurityDeposit.
  ///
  /// In th, this message translates to:
  /// **'ค่าประกันความเสียหาย'**
  String get labelSecurityDeposit;

  /// No description provided for @labelDeposit.
  ///
  /// In th, this message translates to:
  /// **'ค่ามัดจำ'**
  String get labelDeposit;

  /// No description provided for @labelMaintenanceFee.
  ///
  /// In th, this message translates to:
  /// **'ค่าบำรุงรักษา'**
  String get labelMaintenanceFee;

  /// No description provided for @labelMonthlyRent.
  ///
  /// In th, this message translates to:
  /// **'ค่ารายเดือน'**
  String get labelMonthlyRent;

  /// No description provided for @labelFurnitureFee.
  ///
  /// In th, this message translates to:
  /// **'ค่าบริการเฟอร์นิเจอร์'**
  String get labelFurnitureFee;

  /// No description provided for @labelAddress.
  ///
  /// In th, this message translates to:
  /// **'ที่อยู่'**
  String get labelAddress;

  /// No description provided for @labelEquipment.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ในห้อง'**
  String get labelEquipment;

  /// No description provided for @labelRules.
  ///
  /// In th, this message translates to:
  /// **'กฎของหอพัก'**
  String get labelRules;

  /// No description provided for @labelContact.
  ///
  /// In th, this message translates to:
  /// **'ช่องทางการติดต่อ'**
  String get labelContact;

  /// No description provided for @labelEmail.
  ///
  /// In th, this message translates to:
  /// **'อีเมล'**
  String get labelEmail;

  /// No description provided for @labelPhone.
  ///
  /// In th, this message translates to:
  /// **'เบอร์โทร'**
  String get labelPhone;

  /// No description provided for @labelRating.
  ///
  /// In th, this message translates to:
  /// **'คะแนน'**
  String get labelRating;

  /// No description provided for @labelReview.
  ///
  /// In th, this message translates to:
  /// **'รีวิว'**
  String get labelReview;

  /// No description provided for @labelDate.
  ///
  /// In th, this message translates to:
  /// **'วันที่'**
  String get labelDate;

  /// No description provided for @labelUser.
  ///
  /// In th, this message translates to:
  /// **'ผู้ใช้'**
  String get labelUser;

  /// No description provided for @labelTenants.
  ///
  /// In th, this message translates to:
  /// **'ผู้เช่า'**
  String get labelTenants;

  /// No description provided for @labelImages.
  ///
  /// In th, this message translates to:
  /// **'รูปภาพ'**
  String get labelImages;

  /// No description provided for @roomTypeFan.
  ///
  /// In th, this message translates to:
  /// **'ห้องพัดลม'**
  String get roomTypeFan;

  /// No description provided for @roomTypeAir.
  ///
  /// In th, this message translates to:
  /// **'ห้องแอร์'**
  String get roomTypeAir;

  /// No description provided for @dormTypeMale.
  ///
  /// In th, this message translates to:
  /// **'หอชาย'**
  String get dormTypeMale;

  /// No description provided for @dormTypeFemale.
  ///
  /// In th, this message translates to:
  /// **'หอหญิง'**
  String get dormTypeFemale;

  /// No description provided for @dormTypeMixed.
  ///
  /// In th, this message translates to:
  /// **'หอรวม'**
  String get dormTypeMixed;

  /// No description provided for @ratingOutOf5.
  ///
  /// In th, this message translates to:
  /// **'คะแนน {rating}/5'**
  String ratingOutOf5(Object rating);

  /// No description provided for @noReviewsYet.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีการรีวิว'**
  String get noReviewsYet;

  /// No description provided for @reviewCount.
  ///
  /// In th, this message translates to:
  /// **'({count} รีวิว)'**
  String reviewCount(Object count);

  /// No description provided for @reviewsTitle.
  ///
  /// In th, this message translates to:
  /// **'รีวิว'**
  String get reviewsTitle;

  /// No description provided for @loadingUsername.
  ///
  /// In th, this message translates to:
  /// **'กำลังโหลดชื่อผู้ใช้...'**
  String get loadingUsername;

  /// No description provided for @anonymousUser.
  ///
  /// In th, this message translates to:
  /// **'ผู้ใช้ไม่ระบุชื่อ'**
  String get anonymousUser;

  /// No description provided for @noImages.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีรูปภาพ'**
  String get noImages;

  /// No description provided for @notSpecified.
  ///
  /// In th, this message translates to:
  /// **'ไม่ระบุ'**
  String get notSpecified;

  /// No description provided for @viewDetails.
  ///
  /// In th, this message translates to:
  /// **'ดูรายละเอียด'**
  String get viewDetails;

  /// No description provided for @dormDetailTitle.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดหอพัก'**
  String get dormDetailTitle;

  /// No description provided for @dormDetailTitleWithName.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดหอพัก {name}'**
  String dormDetailTitleWithName(Object name);

  /// No description provided for @dormNotFound.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบข้อมูลหอพัก'**
  String get dormNotFound;

  /// No description provided for @dormLocationIncomplete.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลหอพักนี้ยังไม่ครบถ้วน'**
  String get dormLocationIncomplete;

  /// No description provided for @dormNoDormitories.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีข้อมูลหอพัก'**
  String get dormNoDormitories;

  /// No description provided for @dormRecommended.
  ///
  /// In th, this message translates to:
  /// **'หอพักที่แนะนำ'**
  String get dormRecommended;

  /// No description provided for @dormOwnedCount.
  ///
  /// In th, this message translates to:
  /// **'จำนวนหอพักที่คุณเป็นเจ้าของ: {count}'**
  String dormOwnedCount(Object count);

  /// No description provided for @dormAddButton.
  ///
  /// In th, this message translates to:
  /// **'เพิ่มหอพัก +'**
  String get dormAddButton;

  /// No description provided for @dormListTitle.
  ///
  /// In th, this message translates to:
  /// **'รายการหอพัก'**
  String get dormListTitle;

  /// No description provided for @userNotFound.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบข้อมูลผู้ใช้'**
  String get userNotFound;

  /// No description provided for @userLoadFailed.
  ///
  /// In th, this message translates to:
  /// **'ไม่สามารถดึงข้อมูลผู้ใช้ได้'**
  String get userLoadFailed;

  /// No description provided for @bookingRoomsFullTitle.
  ///
  /// In th, this message translates to:
  /// **'ห้องพักเต็ม'**
  String get bookingRoomsFullTitle;

  /// No description provided for @bookingRoomsFullMessage.
  ///
  /// In th, this message translates to:
  /// **'หอพักนี้ไม่มีห้องว่างแล้ว'**
  String get bookingRoomsFullMessage;

  /// No description provided for @bookingAlreadyBooked.
  ///
  /// In th, this message translates to:
  /// **'คุณมีการจองหอพักแล้วไม่สามารถจองเพิ่มได้'**
  String get bookingAlreadyBooked;

  /// No description provided for @bookingAlreadyStaying.
  ///
  /// In th, this message translates to:
  /// **'คุณมีหอพักอยู่แล้ว ไม่สามารถทำการจองใหม่ได้'**
  String get bookingAlreadyStaying;

  /// No description provided for @bookingConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'จองหอพัก'**
  String get bookingConfirmTitle;

  /// No description provided for @bookingConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณต้องการจองหอพักนี้หรือไม่?'**
  String get bookingConfirmMessage;

  /// No description provided for @bookingRoomJustFilled.
  ///
  /// In th, this message translates to:
  /// **'ขออภัย ห้องเพิ่งเต็มไปเมื่อสักครู่'**
  String get bookingRoomJustFilled;

  /// No description provided for @bookingError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการจองหอพัก'**
  String get bookingError;

  /// No description provided for @bookingSuccessTitle.
  ///
  /// In th, this message translates to:
  /// **'การจองสำเร็จ'**
  String get bookingSuccessTitle;

  /// No description provided for @bookingSuccessMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณได้จองหอพักเรียบร้อยแล้ว\nรอการยืนยันจากเจ้าของหอพัก\nหรือทำการติดต่อกับเจ้าของหอพัก'**
  String get bookingSuccessMessage;

  /// No description provided for @fieldPricePerTerm.
  ///
  /// In th, this message translates to:
  /// **'ราคาหอพัก (บาท/เทอม)'**
  String get fieldPricePerTerm;

  /// No description provided for @fieldOccupantsPerRoom.
  ///
  /// In th, this message translates to:
  /// **'จำนวนคนพัก/ห้อง'**
  String get fieldOccupantsPerRoom;

  /// No description provided for @fieldElectricityRate.
  ///
  /// In th, this message translates to:
  /// **'ค่าไฟ (หน่วยละ)'**
  String get fieldElectricityRate;

  /// No description provided for @fieldWaterRate.
  ///
  /// In th, this message translates to:
  /// **'ค่าน้ำ (หน่วยละ)'**
  String get fieldWaterRate;

  /// No description provided for @fieldEquipment.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ที่มีในห้องพัก'**
  String get fieldEquipment;

  /// No description provided for @fieldFurnitureFee.
  ///
  /// In th, this message translates to:
  /// **'ค่าเฟอร์นิเจอร์เพิ่มเติม'**
  String get fieldFurnitureFee;

  /// No description provided for @fieldContact.
  ///
  /// In th, this message translates to:
  /// **'ช่องทางติดต่อ'**
  String get fieldContact;

  /// No description provided for @validateRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอก{field}'**
  String validateRequired(Object field);

  /// No description provided for @validateNumber.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกตัวเลขที่ถูกต้อง'**
  String get validateNumber;

  /// No description provided for @validateSelectRoomType.
  ///
  /// In th, this message translates to:
  /// **'กรุณาเลือกประเภทห้องพัก'**
  String get validateSelectRoomType;

  /// No description provided for @validateSelectDormType.
  ///
  /// In th, this message translates to:
  /// **'กรุณาเลือกประเภทหอพัก'**
  String get validateSelectDormType;

  /// No description provided for @dormAddPickImages.
  ///
  /// In th, this message translates to:
  /// **'กรุณาเลือกรูปภาพ'**
  String get dormAddPickImages;

  /// No description provided for @dormAddSuccess.
  ///
  /// In th, this message translates to:
  /// **'เพิ่มข้อมูลหอพักและสร้างห้องแชทเรียบร้อยแล้ว'**
  String get dormAddSuccess;

  /// No description provided for @dormAddLoginRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณาล็อกอินก่อนเพิ่มหอพัก'**
  String get dormAddLoginRequired;

  /// No description provided for @dormEditTitle.
  ///
  /// In th, this message translates to:
  /// **'แก้ไขข้อมูลหอพัก'**
  String get dormEditTitle;

  /// No description provided for @dormEditNoChanges.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีการเปลี่ยนแปลงข้อมูล'**
  String get dormEditNoChanges;

  /// No description provided for @dormEditConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการบันทึก'**
  String get dormEditConfirmTitle;

  /// No description provided for @dormEditConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจหรือไม่ว่าต้องการบันทึกข้อมูลนี้?'**
  String get dormEditConfirmMessage;

  /// No description provided for @dormEditSaved.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลหอพักได้รับการอัปเดต'**
  String get dormEditSaved;

  /// No description provided for @dormEditSaveError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการบันทึกข้อมูล'**
  String get dormEditSaveError;

  /// No description provided for @dormImagesTitle.
  ///
  /// In th, this message translates to:
  /// **'รูปภาพของหอพัก'**
  String get dormImagesTitle;

  /// No description provided for @dormAddImage.
  ///
  /// In th, this message translates to:
  /// **'เพิ่มรูปภาพ'**
  String get dormAddImage;

  /// No description provided for @editPin.
  ///
  /// In th, this message translates to:
  /// **'แก้ไขตำแหน่งหมุด'**
  String get editPin;

  /// No description provided for @locationServiceDisabledTitle.
  ///
  /// In th, this message translates to:
  /// **'ไม่สามารถเปิดบริการตำแหน่ง'**
  String get locationServiceDisabledTitle;

  /// No description provided for @locationServiceDisabledMessage.
  ///
  /// In th, this message translates to:
  /// **'โปรดเปิดบริการตำแหน่งในการตั้งค่าอุปกรณ์ของคุณ'**
  String get locationServiceDisabledMessage;

  /// No description provided for @locationPermissionTitle.
  ///
  /// In th, this message translates to:
  /// **'ขอสิทธิ์เข้าถึงตำแหน่ง'**
  String get locationPermissionTitle;

  /// No description provided for @locationPermissionMessage.
  ///
  /// In th, this message translates to:
  /// **'แอปนี้ต้องการเข้าถึงตำแหน่งของคุณเพื่อระบุตำแหน่งของหมุดในแผนที่ คุณต้องการอนุญาตหรือไม่?'**
  String get locationPermissionMessage;

  /// No description provided for @locationDeny.
  ///
  /// In th, this message translates to:
  /// **'ปฏิเสธ'**
  String get locationDeny;

  /// No description provided for @locationAllow.
  ///
  /// In th, this message translates to:
  /// **'อนุญาต'**
  String get locationAllow;

  /// No description provided for @locationDeniedForeverTitle.
  ///
  /// In th, this message translates to:
  /// **'ไม่สามารถเข้าถึงตำแหน่งได้'**
  String get locationDeniedForeverTitle;

  /// No description provided for @locationDeniedForeverMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณได้บล็อกการเข้าถึงตำแหน่ง หากต้องการเปิดใช้งาน โปรดไปที่การตั้งค่าและอนุญาตสิทธิ์ให้แอปนี้'**
  String get locationDeniedForeverMessage;

  /// No description provided for @locationOpenSettings.
  ///
  /// In th, this message translates to:
  /// **'ไปที่การตั้งค่า'**
  String get locationOpenSettings;

  /// No description provided for @locationPermissionRequired.
  ///
  /// In th, this message translates to:
  /// **'โปรดให้สิทธิ์เข้าถึงตำแหน่ง'**
  String get locationPermissionRequired;

  /// No description provided for @searchHint.
  ///
  /// In th, this message translates to:
  /// **'ค้นหาหอพัก'**
  String get searchHint;

  /// No description provided for @searchChooseFilter.
  ///
  /// In th, this message translates to:
  /// **'เลือกการกรอง'**
  String get searchChooseFilter;

  /// No description provided for @searchFilterByPrice.
  ///
  /// In th, this message translates to:
  /// **'กรองตามราคา'**
  String get searchFilterByPrice;

  /// No description provided for @searchFilterByRating.
  ///
  /// In th, this message translates to:
  /// **'กรองตามคะแนน'**
  String get searchFilterByRating;

  /// No description provided for @searchSortPriceDesc.
  ///
  /// In th, this message translates to:
  /// **'เรียงตามราคา: สูงไปต่ำ'**
  String get searchSortPriceDesc;

  /// No description provided for @searchSortPriceAsc.
  ///
  /// In th, this message translates to:
  /// **'เรียงตามราคา: ต่ำไปสูง'**
  String get searchSortPriceAsc;

  /// No description provided for @searchSortRatingDesc.
  ///
  /// In th, this message translates to:
  /// **'เรียงตามคะแนน: สูงไปต่ำ'**
  String get searchSortRatingDesc;

  /// No description provided for @searchSortRatingAsc.
  ///
  /// In th, this message translates to:
  /// **'เรียงตามคะแนน: ต่ำไปสูง'**
  String get searchSortRatingAsc;

  /// No description provided for @searchLoadError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการโหลดหอพัก'**
  String get searchLoadError;

  /// No description provided for @searchEnterQuery.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกข้อมูลค้นหา'**
  String get searchEnterQuery;

  /// No description provided for @searchNoResults.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบหอพักที่ตรงตามเงื่อนไข'**
  String get searchNoResults;

  /// No description provided for @favoritesTitle.
  ///
  /// In th, this message translates to:
  /// **'หอพักที่ถูกใจ'**
  String get favoritesTitle;

  /// No description provided for @favoritesEmpty.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีหอพักที่ถูกใจ'**
  String get favoritesEmpty;

  /// No description provided for @tenantsLoadError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการดึงข้อมูลผู้เช่า'**
  String get tenantsLoadError;

  /// No description provided for @tenantsNone.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีผู้เช่า'**
  String get tenantsNone;

  /// No description provided for @tenantsCount.
  ///
  /// In th, this message translates to:
  /// **'ผู้เช่า ({count} คน):'**
  String tenantsCount(Object count);

  /// No description provided for @tooltipTenants.
  ///
  /// In th, this message translates to:
  /// **'ผู้เช่า'**
  String get tooltipTenants;

  /// No description provided for @tooltipBookings.
  ///
  /// In th, this message translates to:
  /// **'ผู้จอง'**
  String get tooltipBookings;

  /// No description provided for @tooltipAllChats.
  ///
  /// In th, this message translates to:
  /// **'แชททั้งหมด'**
  String get tooltipAllChats;

  /// No description provided for @reviewDormRating.
  ///
  /// In th, this message translates to:
  /// **'รีวิวหอพัก: คะแนน {rating}'**
  String reviewDormRating(Object rating);

  /// No description provided for @usersLoadError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการดึงข้อมูลผู้ใช้: {error}'**
  String usersLoadError(Object error);

  /// No description provided for @pickImages.
  ///
  /// In th, this message translates to:
  /// **'เลือกรูปภาพ'**
  String get pickImages;

  /// No description provided for @dormAddTitle.
  ///
  /// In th, this message translates to:
  /// **'เพิ่มหอพัก'**
  String get dormAddTitle;

  /// No description provided for @dormImageUploadFailed.
  ///
  /// In th, this message translates to:
  /// **'อัปโหลดรูปภาพไม่สำเร็จ'**
  String get dormImageUploadFailed;

  /// No description provided for @dormAddConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการเพิ่มข้อมูล'**
  String get dormAddConfirmTitle;

  /// No description provided for @dormAddConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจหรือไม่ว่าจะเพิ่มข้อมูลนี้?'**
  String get dormAddConfirmMessage;

  /// No description provided for @navHome.
  ///
  /// In th, this message translates to:
  /// **'หน้าแรก'**
  String get navHome;

  /// No description provided for @navDormitories.
  ///
  /// In th, this message translates to:
  /// **'หอพัก'**
  String get navDormitories;

  /// No description provided for @navDormList.
  ///
  /// In th, this message translates to:
  /// **'รายการหอพัก'**
  String get navDormList;

  /// No description provided for @navProfile.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลส่วนตัว'**
  String get navProfile;

  /// No description provided for @imageLoadFailed.
  ///
  /// In th, this message translates to:
  /// **'ไม่สามารถโหลดภาพได้'**
  String get imageLoadFailed;

  /// No description provided for @exitAppTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการออกจากแอป'**
  String get exitAppTitle;

  /// No description provided for @exitAppMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณต้องการออกจากแอปหรือไม่?'**
  String get exitAppMessage;

  /// No description provided for @exitAppConfirm.
  ///
  /// In th, this message translates to:
  /// **'ออกจากแอป'**
  String get exitAppConfirm;

  /// No description provided for @logout.
  ///
  /// In th, this message translates to:
  /// **'ออกจากระบบ'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการออกจากระบบ'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจว่าต้องการออกจากระบบหรือไม่?'**
  String get logoutConfirmMessage;

  /// No description provided for @commonYes.
  ///
  /// In th, this message translates to:
  /// **'ใช่'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In th, this message translates to:
  /// **'ไม่'**
  String get commonNo;

  /// No description provided for @passwordRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกรหัสผ่าน'**
  String get passwordRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านต้องมีความยาวอย่างน้อย {min} ตัวอักษร'**
  String passwordTooShort(Object min);

  /// No description provided for @profileNoFullname.
  ///
  /// In th, this message translates to:
  /// **'ไม่ได้ระบุชื่อ'**
  String get profileNoFullname;

  /// No description provided for @profileNoUsername.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีชื่อผู้ใช้'**
  String get profileNoUsername;

  /// No description provided for @profileNoPhone.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีเบอร์โทร'**
  String get profileNoPhone;

  /// No description provided for @profilePhotoConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการเปลี่ยนรูปโปรไฟล์'**
  String get profilePhotoConfirmTitle;

  /// No description provided for @profilePhotoConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจว่าจะเปลี่ยนรูปโปรไฟล์?'**
  String get profilePhotoConfirmMessage;

  /// No description provided for @profilePhotoUploadFailed.
  ///
  /// In th, this message translates to:
  /// **'อัปโหลดรูปโปรไฟล์ไม่สำเร็จ'**
  String get profilePhotoUploadFailed;

  /// No description provided for @profileEdit.
  ///
  /// In th, this message translates to:
  /// **'แก้ไขข้อมูล'**
  String get profileEdit;

  /// No description provided for @profileEditTitle.
  ///
  /// In th, this message translates to:
  /// **'แก้ไขข้อมูลส่วนตัว'**
  String get profileEditTitle;

  /// No description provided for @profileUsername.
  ///
  /// In th, this message translates to:
  /// **'ชื่อโปรไฟล์'**
  String get profileUsername;

  /// No description provided for @profileFullname.
  ///
  /// In th, this message translates to:
  /// **'ชื่อ-นามสกุล'**
  String get profileFullname;

  /// No description provided for @profileFullnameHint.
  ///
  /// In th, this message translates to:
  /// **'กรอกชื่อ-นามสกุล'**
  String get profileFullnameHint;

  /// No description provided for @profilePhoneHint.
  ///
  /// In th, this message translates to:
  /// **'กรอกเบอร์โทรใหม่'**
  String get profilePhoneHint;

  /// No description provided for @profileIncomplete.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกข้อมูลให้ครบถ้วน'**
  String get profileIncomplete;

  /// No description provided for @profileInvalidPhone.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกเบอร์โทร 10 หลัก'**
  String get profileInvalidPhone;

  /// No description provided for @profileSaveConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการเปลี่ยนแปลงข้อมูล'**
  String get profileSaveConfirmTitle;

  /// No description provided for @profileSaveConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจว่าต้องการบันทึกการเปลี่ยนแปลงข้อมูลนี้?'**
  String get profileSaveConfirmMessage;

  /// No description provided for @profileSaved.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลได้รับการอัปเดตแล้ว'**
  String get profileSaved;

  /// No description provided for @menuMyDormDetails.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดหอพักของคุณ'**
  String get menuMyDormDetails;

  /// No description provided for @menuMyDorm.
  ///
  /// In th, this message translates to:
  /// **'หอพักของคุณ'**
  String get menuMyDorm;

  /// No description provided for @menuReportIssue.
  ///
  /// In th, this message translates to:
  /// **'แจ้งระบบต่างๆ'**
  String get menuReportIssue;

  /// No description provided for @accountInfoTitle.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลบัญชี'**
  String get accountInfoTitle;

  /// No description provided for @changePassword.
  ///
  /// In th, this message translates to:
  /// **'เปลี่ยนรหัสผ่าน'**
  String get changePassword;

  /// No description provided for @passwordCurrent.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านเดิม'**
  String get passwordCurrent;

  /// No description provided for @passwordNew.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านใหม่'**
  String get passwordNew;

  /// No description provided for @passwordConfirmNew.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันรหัสผ่านใหม่'**
  String get passwordConfirmNew;

  /// No description provided for @passwordSameAsOld.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสเดิม'**
  String get passwordSameAsOld;

  /// No description provided for @passwordMismatch.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านไม่ตรงกัน'**
  String get passwordMismatch;

  /// No description provided for @passwordChanged.
  ///
  /// In th, this message translates to:
  /// **'เปลี่ยนรหัสผ่านสำเร็จ'**
  String get passwordChanged;

  /// No description provided for @passwordWrongCurrent.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านเดิมไม่ถูกต้อง'**
  String get passwordWrongCurrent;

  /// No description provided for @passwordWeak.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านใหม่คาดเดาง่ายเกินไป'**
  String get passwordWeak;

  /// No description provided for @authTooManyRequests.
  ///
  /// In th, this message translates to:
  /// **'ลองผิดหลายครั้งเกินไป กรุณารอสักครู่'**
  String get authTooManyRequests;

  /// No description provided for @settingsTheme.
  ///
  /// In th, this message translates to:
  /// **'ธีม'**
  String get settingsTheme;

  /// No description provided for @themeDarkMode.
  ///
  /// In th, this message translates to:
  /// **'โหมดมืด'**
  String get themeDarkMode;

  /// No description provided for @aboutTitle.
  ///
  /// In th, this message translates to:
  /// **'เกี่ยวกับเรา'**
  String get aboutTitle;

  /// No description provided for @aboutAppTitle.
  ///
  /// In th, this message translates to:
  /// **'เกี่ยวกับแอปของเรา'**
  String get aboutAppTitle;

  /// No description provided for @aboutAppBody.
  ///
  /// In th, this message translates to:
  /// **'แอปของเราถูกสร้างขึ้นเพื่อช่วยนักศึกษาในการจองหอพักในมหาวิทยาลัยโดยง่ายและสะดวก เรามีความมุ่งมั่นในการให้บริการที่ดีที่สุดแก่ผู้ใช้'**
  String get aboutAppBody;

  /// No description provided for @aboutVisionTitle.
  ///
  /// In th, this message translates to:
  /// **'วิสัยทัศน์และพันธกิจ'**
  String get aboutVisionTitle;

  /// No description provided for @aboutVisionBody.
  ///
  /// In th, this message translates to:
  /// **'วิสัยทัศน์ของเราคือการทำให้การจองหอพักเป็นเรื่องง่ายและสะดวกสำหรับนักศึกษา โดยการให้บริการที่มีคุณภาพและตอบสนองความต้องการของผู้ใช้'**
  String get aboutVisionBody;

  /// No description provided for @aboutFeaturesTitle.
  ///
  /// In th, this message translates to:
  /// **'ฟีเจอร์หลักของแอป'**
  String get aboutFeaturesTitle;

  /// No description provided for @aboutFeaturesBody.
  ///
  /// In th, this message translates to:
  /// **'• ค้นหาหอพักที่ตรงกับความต้องการ\n• การจองหอพักออนไลน์\n• การจัดการข้อมูลหอพัก\n• การติดต่อผู้ดูแลหอพักได้โดยตรง'**
  String get aboutFeaturesBody;

  /// No description provided for @aboutTeamTitle.
  ///
  /// In th, this message translates to:
  /// **'ทีมงานของเรา'**
  String get aboutTeamTitle;

  /// No description provided for @aboutTeamBody.
  ///
  /// In th, this message translates to:
  /// **'ทีมพัฒนาแอปของเราประกอบด้วยนักพัฒนาที่มีประสบการณ์และทีมออกแบบที่ทุ่มเทในการสร้างประสบการณ์ที่ดีที่สุดสำหรับผู้ใช้'**
  String get aboutTeamBody;

  /// No description provided for @aboutContactTitle.
  ///
  /// In th, this message translates to:
  /// **'ติดต่อเรา'**
  String get aboutContactTitle;

  /// No description provided for @aboutContactBody.
  ///
  /// In th, this message translates to:
  /// **'• อีเมล: support@dormapp.com\n• เบอร์โทร: 123-456-7890\n• ติดตามเราบนโซเชียลมีเดีย: Facebook, Twitter, Instagram'**
  String get aboutContactBody;

  /// No description provided for @issueType.
  ///
  /// In th, this message translates to:
  /// **'ประเภทปัญหา'**
  String get issueType;

  /// No description provided for @issueDescription.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียด'**
  String get issueDescription;

  /// No description provided for @issueAttachImages.
  ///
  /// In th, this message translates to:
  /// **'แนบรูปภาพ'**
  String get issueAttachImages;

  /// No description provided for @issueSubmit.
  ///
  /// In th, this message translates to:
  /// **'ส่งปัญหา'**
  String get issueSubmit;

  /// No description provided for @issueSubmitted.
  ///
  /// In th, this message translates to:
  /// **'ส่งปัญหาเรียบร้อยแล้ว'**
  String get issueSubmitted;

  /// No description provided for @notificationsTitle.
  ///
  /// In th, this message translates to:
  /// **'การแจ้งเตือน'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีการแจ้งเตือน'**
  String get notificationsEmpty;

  /// No description provided for @notificationNewBooking.
  ///
  /// In th, this message translates to:
  /// **'มีการจองใหม่'**
  String get notificationNewBooking;

  /// No description provided for @notificationCancellation.
  ///
  /// In th, this message translates to:
  /// **'มีการยกเลิกการจอง'**
  String get notificationCancellation;

  /// No description provided for @notificationConfirmed.
  ///
  /// In th, this message translates to:
  /// **'การจองสำเร็จ'**
  String get notificationConfirmed;

  /// No description provided for @notificationRejected.
  ///
  /// In th, this message translates to:
  /// **'การจองถูกปฏิเสธ'**
  String get notificationRejected;

  /// No description provided for @labelTime.
  ///
  /// In th, this message translates to:
  /// **'เวลา'**
  String get labelTime;

  /// No description provided for @timeJustNow.
  ///
  /// In th, this message translates to:
  /// **'เพิ่งเกิดขึ้น'**
  String get timeJustNow;

  /// No description provided for @timeDaysAgo.
  ///
  /// In th, this message translates to:
  /// **'{count} วันก่อน'**
  String timeDaysAgo(int count);

  /// No description provided for @timeHoursAgo.
  ///
  /// In th, this message translates to:
  /// **'{count} ชั่วโมงก่อน'**
  String timeHoursAgo(int count);

  /// No description provided for @timeMinutesAgo.
  ///
  /// In th, this message translates to:
  /// **'{count} นาทีที่แล้ว'**
  String timeMinutesAgo(int count);

  /// No description provided for @bookingErrorDormNotFound.
  ///
  /// In th, this message translates to:
  /// **'หอพักไม่พบหรือไม่มีอยู่'**
  String get bookingErrorDormNotFound;

  /// No description provided for @bookingErrorUserNotInBookings.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบผู้ใช้ในรายการจอง'**
  String get bookingErrorUserNotInBookings;

  /// No description provided for @bookingAcceptTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการจอง'**
  String get bookingAcceptTitle;

  /// No description provided for @bookingAcceptMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจว่าต้องการรับผู้เช่ารายนี้หรือไม่?'**
  String get bookingAcceptMessage;

  /// No description provided for @bookingAccepted.
  ///
  /// In th, this message translates to:
  /// **'การจองสำเร็จและคุณได้ย้ายเข้าหอพักแล้ว'**
  String get bookingAccepted;

  /// No description provided for @bookingRejectTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการปฏิเสธการจอง'**
  String get bookingRejectTitle;

  /// No description provided for @bookingRejectMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจว่าต้องการปฏิเสธผู้เช่ารายนี้หรือไม่?'**
  String get bookingRejectMessage;

  /// No description provided for @bookingReject.
  ///
  /// In th, this message translates to:
  /// **'ปฏิเสธ'**
  String get bookingReject;

  /// No description provided for @bookingRejected.
  ///
  /// In th, this message translates to:
  /// **'ปฏิเสธการจองเรียบร้อยแล้ว'**
  String get bookingRejected;

  /// No description provided for @bookingRejectError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการปฏิเสธการจอง'**
  String get bookingRejectError;

  /// No description provided for @bookingListTitle.
  ///
  /// In th, this message translates to:
  /// **'รายชื่อผู้จอง'**
  String get bookingListTitle;

  /// No description provided for @bookingListEmpty.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีการจอง'**
  String get bookingListEmpty;

  /// No description provided for @bookingNoEmail.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีอีเมล'**
  String get bookingNoEmail;

  /// No description provided for @bookingNoPhone.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีเบอร์'**
  String get bookingNoPhone;

  /// No description provided for @bookingAcceptButton.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการเข้าหอพัก'**
  String get bookingAcceptButton;

  /// No description provided for @bookingRejectButton.
  ///
  /// In th, this message translates to:
  /// **'ปฏิเสธการจอง'**
  String get bookingRejectButton;

  /// No description provided for @chatOpen.
  ///
  /// In th, this message translates to:
  /// **'เปิดการสนทนา'**
  String get chatOpen;

  /// No description provided for @myBookingTitle.
  ///
  /// In th, this message translates to:
  /// **'หอพักที่คุณจองไว้'**
  String get myBookingTitle;

  /// No description provided for @myBookingNone.
  ///
  /// In th, this message translates to:
  /// **'คุณยังไม่ได้จองหอพักใด ๆ'**
  String get myBookingNone;

  /// No description provided for @myBookingCancel.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิกการจอง'**
  String get myBookingCancel;

  /// No description provided for @chatWithOwner.
  ///
  /// In th, this message translates to:
  /// **'คุยกับเจ้าของหอพัก'**
  String get chatWithOwner;

  /// No description provided for @myBookingCancelTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการยกเลิก'**
  String get myBookingCancelTitle;

  /// No description provided for @myBookingCancelMessage.
  ///
  /// In th, this message translates to:
  /// **'แน่ใจหรือไม่ว่าต้องการยกเลิกการจอง'**
  String get myBookingCancelMessage;

  /// No description provided for @myBookingCancelled.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิกการจองหอพักเรียบร้อยแล้ว'**
  String get myBookingCancelled;

  /// No description provided for @tenantRemoveTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการลบ'**
  String get tenantRemoveTitle;

  /// No description provided for @tenantRemoveMessage.
  ///
  /// In th, this message translates to:
  /// **'กรุณาใส่รหัสผ่านเพื่อยืนยันการลบผู้เช่า'**
  String get tenantRemoveMessage;

  /// No description provided for @labelPassword.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่าน'**
  String get labelPassword;

  /// No description provided for @tenantRemoved.
  ///
  /// In th, this message translates to:
  /// **'ลบผู้เช่าสำเร็จ'**
  String get tenantRemoved;

  /// No description provided for @passwordIncorrect.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านไม่ถูกต้อง'**
  String get passwordIncorrect;

  /// No description provided for @tenantListTitle.
  ///
  /// In th, this message translates to:
  /// **'รายชื่อผู้เช่า'**
  String get tenantListTitle;

  /// No description provided for @tenantsNoneInDorm.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีผู้เช่าในหอพักนี้'**
  String get tenantsNoneInDorm;

  /// No description provided for @chatMessageButton.
  ///
  /// In th, this message translates to:
  /// **'ข้อความ'**
  String get chatMessageButton;

  /// No description provided for @myDormTitle.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดหอพักของคุณ'**
  String get myDormTitle;

  /// No description provided for @myDormCurrent.
  ///
  /// In th, this message translates to:
  /// **'หอพักปัจจุบัน'**
  String get myDormCurrent;

  /// No description provided for @myDormNone.
  ///
  /// In th, this message translates to:
  /// **'ตอนนี้คุณไม่มีหอพัก'**
  String get myDormNone;

  /// No description provided for @myDormInfo.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลหอพักปัจจุบัน'**
  String get myDormInfo;

  /// No description provided for @chatOwnerButton.
  ///
  /// In th, this message translates to:
  /// **'เข้าสู่การสนทนาเจ้าของหอพัก'**
  String get chatOwnerButton;

  /// No description provided for @chatGroupButton.
  ///
  /// In th, this message translates to:
  /// **'เข้าสู่แชทกลุ่ม'**
  String get chatGroupButton;

  /// No description provided for @reviewDorm.
  ///
  /// In th, this message translates to:
  /// **'รีวิวหอพัก'**
  String get reviewDorm;

  /// No description provided for @reviewWrite.
  ///
  /// In th, this message translates to:
  /// **'เขียนรีวิว'**
  String get reviewWrite;

  /// No description provided for @reviewHint.
  ///
  /// In th, this message translates to:
  /// **'ป้อนรีวิวของคุณที่นี่'**
  String get reviewHint;

  /// No description provided for @reviewSubmit.
  ///
  /// In th, this message translates to:
  /// **'ส่งรีวิว'**
  String get reviewSubmit;

  /// No description provided for @reviewSaveError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดในการบันทึกรีวิว'**
  String get reviewSaveError;

  /// No description provided for @reviewIncomplete.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกข้อความรีวิวและเลือกคะแนน'**
  String get reviewIncomplete;

  /// No description provided for @chatNoConversation.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีการสนทนาในห้องนี้'**
  String get chatNoConversation;

  /// No description provided for @chatMessageMissing.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบข้อความนี้'**
  String get chatMessageMissing;

  /// No description provided for @chatNotOwnMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณลบได้เฉพาะข้อความของตัวเอง'**
  String get chatNotOwnMessage;

  /// No description provided for @chatLockedOtherDevice.
  ///
  /// In th, this message translates to:
  /// **'ข้อความนี้เข้ารหัสไว้กับอุปกรณ์เครื่องอื่น'**
  String get chatLockedOtherDevice;

  /// No description provided for @chatLockedDecrypting.
  ///
  /// In th, this message translates to:
  /// **'กำลังถอดรหัส...'**
  String get chatLockedDecrypting;

  /// No description provided for @chatLockedFailed.
  ///
  /// In th, this message translates to:
  /// **'ถอดรหัสไม่สำเร็จ'**
  String get chatLockedFailed;

  /// No description provided for @chatLockedEncrypted.
  ///
  /// In th, this message translates to:
  /// **'ข้อความที่เข้ารหัส'**
  String get chatLockedEncrypted;

  /// No description provided for @chatSendFailed.
  ///
  /// In th, this message translates to:
  /// **'ส่งข้อความล้มเหลว: {error}'**
  String chatSendFailed(Object error);

  /// No description provided for @chatDeleteMessage.
  ///
  /// In th, this message translates to:
  /// **'ลบข้อความ'**
  String get chatDeleteMessage;

  /// No description provided for @chatMessageDeleted.
  ///
  /// In th, this message translates to:
  /// **'ลบข้อความแล้ว'**
  String get chatMessageDeleted;

  /// No description provided for @chatDeleteFailed.
  ///
  /// In th, this message translates to:
  /// **'ลบข้อความไม่สำเร็จ: {error}'**
  String chatDeleteFailed(Object error);

  /// No description provided for @chatGroupTitle.
  ///
  /// In th, this message translates to:
  /// **'กลุ่มหอพัก'**
  String get chatGroupTitle;

  /// No description provided for @chatTenantTitle.
  ///
  /// In th, this message translates to:
  /// **'ผู้เช่า'**
  String get chatTenantTitle;

  /// No description provided for @chatInputHint.
  ///
  /// In th, this message translates to:
  /// **'พิมพ์ข้อความ...'**
  String get chatInputHint;

  /// No description provided for @chatEncryptedTooltip.
  ///
  /// In th, this message translates to:
  /// **'ข้อความถูกเข้ารหัสแบบ end-to-end'**
  String get chatEncryptedTooltip;

  /// No description provided for @chatNotEncryptedTooltip.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่เข้ารหัส (อีกฝั่งต้องอัปเดตแอปก่อน)'**
  String get chatNotEncryptedTooltip;

  /// No description provided for @loginTitle.
  ///
  /// In th, this message translates to:
  /// **'เข้าสู่ระบบ'**
  String get loginTitle;

  /// No description provided for @register.
  ///
  /// In th, this message translates to:
  /// **'สมัครสมาชิก'**
  String get register;

  /// No description provided for @resetPassword.
  ///
  /// In th, this message translates to:
  /// **'รีเซ็ตรหัสผ่าน'**
  String get resetPassword;

  /// No description provided for @emailRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกอีเมล'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In th, this message translates to:
  /// **'กรอกรูปแบบอีเมลที่ถูกต้อง'**
  String get emailInvalid;

  /// No description provided for @emailHint.
  ///
  /// In th, this message translates to:
  /// **'กรอกอีเมลของคุณ'**
  String get emailHint;

  /// No description provided for @passwordHint.
  ///
  /// In th, this message translates to:
  /// **'กรอกรหัสผ่านของคุณ'**
  String get passwordHint;

  /// No description provided for @resetPasswordSent.
  ///
  /// In th, this message translates to:
  /// **'อีเมลรีเซ็ตรหัสผ่านถูกส่งไปแล้ว'**
  String get resetPasswordSent;

  /// No description provided for @loginInvalidCredentials.
  ///
  /// In th, this message translates to:
  /// **'อีเมลหรือรหัสผ่านไม่ถูกต้อง'**
  String get loginInvalidCredentials;

  /// No description provided for @loginNoRole.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบข้อมูลประเภทผู้ใช้'**
  String get loginNoRole;

  /// No description provided for @loginNoRoute.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบหน้าสำหรับบัญชีนี้'**
  String get loginNoRoute;

  /// No description provided for @loginFailed.
  ///
  /// In th, this message translates to:
  /// **'เข้าสู่ระบบไม่สำเร็จ: {error}'**
  String loginFailed(Object error);

  /// No description provided for @chooseRoleTitle.
  ///
  /// In th, this message translates to:
  /// **'เลือกประเภทการใช้งาน'**
  String get chooseRoleTitle;

  /// No description provided for @roleUser.
  ///
  /// In th, this message translates to:
  /// **'ผู้ใช้งานทั่วไป'**
  String get roleUser;

  /// No description provided for @roleOwner.
  ///
  /// In th, this message translates to:
  /// **'ผู้ให้บริการหอพัก'**
  String get roleOwner;

  /// No description provided for @emailInUse.
  ///
  /// In th, this message translates to:
  /// **'อีเมลนี้มีการใช้งานแล้ว กรุณาใช้อีเมลอื่น'**
  String get emailInUse;

  /// No description provided for @termsPageTitle.
  ///
  /// In th, this message translates to:
  /// **'เงื่อนไขและข้อตกลง'**
  String get termsPageTitle;

  /// No description provided for @termsHeading.
  ///
  /// In th, this message translates to:
  /// **'เงื่อนไขและข้อตกลงการใช้บริการ'**
  String get termsHeading;

  /// No description provided for @terms1Title.
  ///
  /// In th, this message translates to:
  /// **'1. ข้อมูลหอพักที่ถูกต้อง'**
  String get terms1Title;

  /// No description provided for @terms1Body.
  ///
  /// In th, this message translates to:
  /// **'  1.1 ผู้ใช้จะต้องให้ข้อมูลเกี่ยวกับหอพักที่ถูกต้องและเป็นปัจจุบัน เช่น ชื่อหอพัก ที่อยู่หอพัก หมายเลขติดต่อ และเอกสารหลักฐานที่ยืนยันว่าผู้ใช้เป็นผู้ดูแลหอพักหรือได้รับอนุญาตในการจัดการหอพักนั้นๆ \n  1.2 ผู้ใช้ต้องรับรองว่าข้อมูลทั้งหมดที่ให้เป็นความจริงและไม่ได้มีเจตนาหลอกลวงหรือปกปิดข้อมูลที่สำคัญ'**
  String get terms1Body;

  /// No description provided for @terms2Title.
  ///
  /// In th, this message translates to:
  /// **'2. การตรวจสอบข้อมูล'**
  String get terms2Title;

  /// No description provided for @terms2Body.
  ///
  /// In th, this message translates to:
  /// **'   2.1 บริษัทมีสิทธิ์ในการตรวจสอบความถูกต้องของข้อมูลที่ผู้ใช้ให้มา โดยอาจมีการตรวจสอบเอกสารหรือการติดต่อสอบถามเพิ่มเติมกับหน่วยงานที่เกี่ยวข้อง\n   2.2 หากพบว่ามีการให้ข้อมูลที่ไม่ถูกต้องหรือเป็นเท็จ บริษัทมีสิทธิ์ในการระงับบัญชีหอพักของผู้ใช้และดำเนินการตามกฏหมายที่เกี่ยวข้อง'**
  String get terms2Body;

  /// No description provided for @terms3Title.
  ///
  /// In th, this message translates to:
  /// **'3. ข้อกำหนดทางกฎหมาย'**
  String get terms3Title;

  /// No description provided for @terms3Body.
  ///
  /// In th, this message translates to:
  /// **'   3.1 ผู้ใช้จะต้องปฏิบัติตามกฎหมายและข้อบังคับที่เกี่ยวข้องกับการจัดการหอพัก รวมถึงกฎหมายท้องถิ่นที่เกี่ยวกับการประกอบกิจการหอพัก \n   3.2 หากพบว่าผู้ใช้ให้ข้อมูลเท็จหรือหลอกลวง บริษัทมีสิทธิ์ที่จะดำเนินการทางกฎหมายเพื่อฟ้องร้องผู้ใช้ในฐานความผิดการให้ข้อมูลอันเป็นเท็จต่อเจ้าพนักงานตามมาตรา 137 ประมวลกฎหมายอาญา ซึ่งมีโทษจำคุกไม่เกินหกเดือน หรือปรับไม่เกินหนึ่งหมื่นบาท หรือทั้งจำทั้งปรับ \n   3.3 นอกจากนี้ บริษัทอาจดำเนินคดีเพื่อเรียกร้องค่าเสียหายที่เกิดขึ้นจากการกระทำดังกล่าว'**
  String get terms3Body;

  /// No description provided for @terms4Title.
  ///
  /// In th, this message translates to:
  /// **'4. การยกเลิกหรือระงับบัญชี'**
  String get terms4Title;

  /// No description provided for @terms4Body.
  ///
  /// In th, this message translates to:
  /// **'   4.1 บริษัทสงวนสิทธิ์ในการยกเลิกหรือระงับบัญชีหอพักของผู้ใช้ทันทีหากพบว่าผู้ใช้ละเมิดเงื่อนไขและข้อกำหนดเหล่านี้\n   4.2 การยกเลิกหรือระงับบัญชีจะส่งผลให้ผู้ใช้ไม่สามารถเข้าถึงบริการที่เกี่ยวข้องทั้งหมด และข้อมูลที่เกี่ยวข้องกับบัญชีจะถูกระงับหรือถูกลบตามนโยบายของบริษัท'**
  String get terms4Body;

  /// No description provided for @terms5Title.
  ///
  /// In th, this message translates to:
  /// **'5. การยอมรับเงื่อนไข'**
  String get terms5Title;

  /// No description provided for @terms5Body.
  ///
  /// In th, this message translates to:
  /// **'   5.1 การสมัครเปิดบัญชีหอพักถือว่าผู้ใช้ได้อ่านและยอมรับเงื่อนไขและข้อกำหนดทั้งหมดที่ระบุไว้ในเอกสารนี้'**
  String get terms5Body;

  /// No description provided for @termsAccept.
  ///
  /// In th, this message translates to:
  /// **'ยอมรับ'**
  String get termsAccept;

  /// No description provided for @registerCheckForm.
  ///
  /// In th, this message translates to:
  /// **'กรุณาตรวจสอบข้อมูลอีกครั้ง'**
  String get registerCheckForm;

  /// No description provided for @registerAcceptTerms.
  ///
  /// In th, this message translates to:
  /// **'คุณต้องยอมรับเงื่อนไขก่อนทำการลงทะเบียน'**
  String get registerAcceptTerms;

  /// No description provided for @registerTitle.
  ///
  /// In th, this message translates to:
  /// **'สร้างบัญชีใหม่'**
  String get registerTitle;

  /// No description provided for @usernameRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกชื่อผู้ใช้'**
  String get usernameRequired;

  /// No description provided for @labelUsername.
  ///
  /// In th, this message translates to:
  /// **'ชื่อผู้ใช้'**
  String get labelUsername;

  /// No description provided for @fullnameRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกชื่อ-นามสกุล'**
  String get fullnameRequired;

  /// No description provided for @phoneRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกเบอร์โทร'**
  String get phoneRequired;

  /// No description provided for @phoneInvalid.
  ///
  /// In th, this message translates to:
  /// **'รูปแบบเบอร์โทรไม่ถูกต้อง'**
  String get phoneInvalid;

  /// No description provided for @emailFormatInvalid.
  ///
  /// In th, this message translates to:
  /// **'รูปแบบอีเมลไม่ถูกต้อง'**
  String get emailFormatInvalid;

  /// No description provided for @labelConfirmPassword.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันรหัสผ่าน'**
  String get labelConfirmPassword;

  /// No description provided for @registerButton.
  ///
  /// In th, this message translates to:
  /// **'ลงทะเบียน'**
  String get registerButton;

  /// No description provided for @registerHaveAccount.
  ///
  /// In th, this message translates to:
  /// **'มีบัญชีอยู่แล้ว? เข้าสู่ระบบ'**
  String get registerHaveAccount;

  /// No description provided for @adminSelectRole.
  ///
  /// In th, this message translates to:
  /// **'เลือกประเภทผู้ใช้'**
  String get adminSelectRole;

  /// No description provided for @adminUserList.
  ///
  /// In th, this message translates to:
  /// **'รายชื่อผู้ใช้'**
  String get adminUserList;

  /// No description provided for @adminOwnerList.
  ///
  /// In th, this message translates to:
  /// **'รายชื่อเจ้าของหอพัก'**
  String get adminOwnerList;

  /// No description provided for @adminUserDetails.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดผู้ใช้'**
  String get adminUserDetails;

  /// No description provided for @adminEditUser.
  ///
  /// In th, this message translates to:
  /// **'แก้ไขข้อมูลผู้ใช้'**
  String get adminEditUser;

  /// No description provided for @adminUserUpdated.
  ///
  /// In th, this message translates to:
  /// **'แก้ไขข้อมูลสำเร็จ'**
  String get adminUserUpdated;

  /// No description provided for @adminDeleteUserTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการลบ'**
  String get adminDeleteUserTitle;

  /// No description provided for @adminDeleteUserMessage.
  ///
  /// In th, this message translates to:
  /// **'คุณแน่ใจหรือไม่ว่าต้องการลบผู้ใช้นี้?'**
  String get adminDeleteUserMessage;

  /// No description provided for @adminUserDeleted.
  ///
  /// In th, this message translates to:
  /// **'ลบผู้ใช้เรียบร้อยแล้ว'**
  String get adminUserDeleted;

  /// No description provided for @adminUserDeleteError.
  ///
  /// In th, this message translates to:
  /// **'ลบผู้ใช้ไม่สำเร็จ: {error}'**
  String adminUserDeleteError(Object error);

  /// No description provided for @adminNoUsers.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบผู้ใช้'**
  String get adminNoUsers;

  /// No description provided for @adminNoOwners.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบเจ้าของหอพัก'**
  String get adminNoOwners;

  /// No description provided for @labelRole.
  ///
  /// In th, this message translates to:
  /// **'ประเภทผู้ใช้'**
  String get labelRole;

  /// No description provided for @labelName.
  ///
  /// In th, this message translates to:
  /// **'ชื่อ'**
  String get labelName;

  /// No description provided for @issuesTitle.
  ///
  /// In th, this message translates to:
  /// **'ปัญหาที่ได้รับแจ้ง'**
  String get issuesTitle;

  /// No description provided for @issueDetailsTitle.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดปัญหา'**
  String get issueDetailsTitle;

  /// No description provided for @issueNone.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีการแจ้งปัญหา'**
  String get issueNone;

  /// No description provided for @issueLabel.
  ///
  /// In th, this message translates to:
  /// **'ปัญหา'**
  String get issueLabel;

  /// No description provided for @issueSubmittedBy.
  ///
  /// In th, this message translates to:
  /// **'แจ้งโดย'**
  String get issueSubmittedBy;

  /// No description provided for @issueSubmittedOn.
  ///
  /// In th, this message translates to:
  /// **'แจ้งเมื่อ'**
  String get issueSubmittedOn;

  /// No description provided for @labelUserId.
  ///
  /// In th, this message translates to:
  /// **'รหัสผู้ใช้'**
  String get labelUserId;

  /// No description provided for @issueAttachedImages.
  ///
  /// In th, this message translates to:
  /// **'รูปภาพที่แนบ'**
  String get issueAttachedImages;

  /// No description provided for @issueNoImages.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีรูปภาพแนบ'**
  String get issueNoImages;

  /// No description provided for @selectItemHint.
  ///
  /// In th, this message translates to:
  /// **'เลือกรายการทางซ้ายเพื่อดูรายละเอียด'**
  String get selectItemHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'th'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'th':
      return AppLocalizationsTh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
