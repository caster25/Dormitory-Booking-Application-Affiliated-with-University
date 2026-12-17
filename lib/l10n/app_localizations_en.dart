// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'AccommoEase';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonClose => 'Close';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonError => 'An error occurred';

  @override
  String commonErrorWithDetail(Object error) {
    return 'An error occurred: $error';
  }

  @override
  String get commonNoData => 'No data';

  @override
  String get commonNotFound => 'Not found';

  @override
  String get commonLoadError => 'Failed to load data';

  @override
  String get commonNoName => 'No name';

  @override
  String get commonSuccess => 'Success';

  @override
  String get commonNotice => 'Notice';

  @override
  String get commonUnknownUser => 'Unknown user';

  @override
  String get commonLoginRequired => 'Please log in first';

  @override
  String unitBaht(Object amount) {
    return '$amount THB';
  }

  @override
  String unitBahtPerTerm(Object amount) {
    return '$amount THB/term';
  }

  @override
  String unitBahtPerUnit(Object amount) {
    return '$amount THB/unit';
  }

  @override
  String unitRooms(Object count) {
    return '$count rooms';
  }

  @override
  String unitPeople(Object count) {
    return '$count people';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageTitle => 'Choose language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageThai => 'ภาษาไทย (Thai)';

  @override
  String get languageEnglish => 'English';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String unitBahtPerMonth(Object amount) {
    return '$amount THB/month';
  }

  @override
  String get labelDormName => 'Dormitory name';

  @override
  String get labelAvailableRooms => 'Available rooms';

  @override
  String get labelTotalRooms => 'Total rooms';

  @override
  String get labelPrice => 'Price';

  @override
  String get labelDormType => 'Dormitory type';

  @override
  String get labelRoomType => 'Room type';

  @override
  String get labelOccupants => 'Occupants';

  @override
  String get labelResidents => 'Residents';

  @override
  String get labelElectricity => 'Electricity';

  @override
  String get labelWater => 'Water';

  @override
  String get labelSecurityDeposit => 'Security deposit';

  @override
  String get labelDeposit => 'Deposit';

  @override
  String get labelMaintenanceFee => 'Maintenance fee';

  @override
  String get labelMonthlyRent => 'Monthly rent';

  @override
  String get labelFurnitureFee => 'Furniture fee';

  @override
  String get labelAddress => 'Address';

  @override
  String get labelEquipment => 'Room equipment';

  @override
  String get labelRules => 'Dormitory rules';

  @override
  String get labelContact => 'Contact';

  @override
  String get labelEmail => 'Email';

  @override
  String get labelPhone => 'Phone';

  @override
  String get labelRating => 'Rating';

  @override
  String get labelReview => 'Review';

  @override
  String get labelDate => 'Date';

  @override
  String get labelUser => 'User';

  @override
  String get labelTenants => 'Tenants';

  @override
  String get labelImages => 'Images';

  @override
  String get roomTypeFan => 'Fan room';

  @override
  String get roomTypeAir => 'Air-conditioned room';

  @override
  String get dormTypeMale => 'Male dormitory';

  @override
  String get dormTypeFemale => 'Female dormitory';

  @override
  String get dormTypeMixed => 'Mixed dormitory';

  @override
  String ratingOutOf5(Object rating) {
    return 'Rating $rating/5';
  }

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String reviewCount(Object count) {
    return '($count reviews)';
  }

  @override
  String get reviewsTitle => 'Reviews';

  @override
  String get loadingUsername => 'Loading user name...';

  @override
  String get anonymousUser => 'Anonymous user';

  @override
  String get noImages => 'No images';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get viewDetails => 'View details';

  @override
  String get dormDetailTitle => 'Dormitory details';

  @override
  String dormDetailTitleWithName(Object name) {
    return 'Dormitory details: $name';
  }

  @override
  String get dormNotFound => 'Dormitory not found';

  @override
  String get dormLocationIncomplete =>
      'This dormitory\'s information is incomplete';

  @override
  String get dormNoDormitories => 'No dormitories yet';

  @override
  String get dormRecommended => 'Recommended dormitories';

  @override
  String dormOwnedCount(Object count) {
    return 'Dormitories you own: $count';
  }

  @override
  String get dormAddButton => 'Add dormitory +';

  @override
  String get dormListTitle => 'Dormitories';

  @override
  String get userNotFound => 'User not found';

  @override
  String get userLoadFailed => 'Could not load user data';

  @override
  String get bookingRoomsFullTitle => 'No rooms available';

  @override
  String get bookingRoomsFullMessage => 'This dormitory has no available rooms';

  @override
  String get bookingAlreadyBooked =>
      'You already have a booking and cannot book another';

  @override
  String get bookingAlreadyStaying =>
      'You already live in a dormitory and cannot make a new booking';

  @override
  String get bookingConfirmTitle => 'Book dormitory';

  @override
  String get bookingConfirmMessage => 'Do you want to book this dormitory?';

  @override
  String get bookingRoomJustFilled => 'Sorry, the last room was just taken';

  @override
  String get bookingError => 'Failed to book the dormitory';

  @override
  String get bookingSuccessTitle => 'Booking successful';

  @override
  String get bookingSuccessMessage =>
      'Your booking has been placed.\nPlease wait for the owner to confirm\nor contact the dormitory owner.';

  @override
  String get fieldPricePerTerm => 'Price (THB/term)';

  @override
  String get fieldOccupantsPerRoom => 'Occupants per room';

  @override
  String get fieldElectricityRate => 'Electricity (per unit)';

  @override
  String get fieldWaterRate => 'Water (per unit)';

  @override
  String get fieldEquipment => 'Equipment in the room';

  @override
  String get fieldFurnitureFee => 'Additional furniture fee';

  @override
  String get fieldContact => 'Contact';

  @override
  String validateRequired(Object field) {
    return 'Please fill in $field';
  }

  @override
  String get validateNumber => 'Please enter a valid number';

  @override
  String get validateSelectRoomType => 'Please select a room type';

  @override
  String get validateSelectDormType => 'Please select a dormitory type';

  @override
  String get dormAddPickImages => 'Please select images';

  @override
  String get dormAddSuccess => 'The dormitory and its chat rooms were created';

  @override
  String get dormAddLoginRequired => 'Please log in before adding a dormitory';

  @override
  String get dormEditTitle => 'Edit dormitory';

  @override
  String get dormEditNoChanges => 'Nothing has changed';

  @override
  String get dormEditConfirmTitle => 'Confirm save';

  @override
  String get dormEditConfirmMessage =>
      'Are you sure you want to save these changes?';

  @override
  String get dormEditSaved => 'Dormitory updated';

  @override
  String get dormEditSaveError => 'Failed to save changes';

  @override
  String get dormImagesTitle => 'Dormitory images';

  @override
  String get dormAddImage => 'Add image';

  @override
  String get editPin => 'Edit map pin';

  @override
  String get locationServiceDisabledTitle => 'Location services are off';

  @override
  String get locationServiceDisabledMessage =>
      'Please turn on location services in your device settings';

  @override
  String get locationPermissionTitle => 'Location permission';

  @override
  String get locationPermissionMessage =>
      'This app needs your location to place the pin on the map. Allow access?';

  @override
  String get locationDeny => 'Deny';

  @override
  String get locationAllow => 'Allow';

  @override
  String get locationDeniedForeverTitle => 'Location access blocked';

  @override
  String get locationDeniedForeverMessage =>
      'You blocked location access. To enable it, go to Settings and allow it for this app.';

  @override
  String get locationOpenSettings => 'Open settings';

  @override
  String get locationPermissionRequired => 'Please allow location access';

  @override
  String get searchHint => 'Search dormitories';

  @override
  String get searchChooseFilter => 'Choose filter';

  @override
  String get searchFilterByPrice => 'Filter by price';

  @override
  String get searchFilterByRating => 'Filter by rating';

  @override
  String get searchSortPriceDesc => 'Price: high to low';

  @override
  String get searchSortPriceAsc => 'Price: low to high';

  @override
  String get searchSortRatingDesc => 'Rating: high to low';

  @override
  String get searchSortRatingAsc => 'Rating: low to high';

  @override
  String get searchLoadError => 'Failed to load dormitories';

  @override
  String get searchEnterQuery => 'Enter something to search';

  @override
  String get searchNoResults => 'No dormitories match your search';

  @override
  String get favoritesTitle => 'Favorite dormitories';

  @override
  String get favoritesEmpty => 'No favorite dormitories';

  @override
  String get tenantsLoadError => 'Failed to load tenants';

  @override
  String get tenantsNone => 'No tenants';

  @override
  String tenantsCount(Object count) {
    return 'Tenants ($count):';
  }

  @override
  String get tooltipTenants => 'Tenants';

  @override
  String get tooltipBookings => 'Bookings';

  @override
  String get tooltipAllChats => 'All chats';

  @override
  String reviewDormRating(Object rating) {
    return 'Dormitory reviews: rating $rating';
  }

  @override
  String usersLoadError(Object error) {
    return 'Failed to load users: $error';
  }

  @override
  String get pickImages => 'Choose images';

  @override
  String get dormAddTitle => 'Add dormitory';

  @override
  String get dormImageUploadFailed => 'Failed to upload images';

  @override
  String get dormAddConfirmTitle => 'Confirm';

  @override
  String get dormAddConfirmMessage =>
      'Are you sure you want to add this dormitory?';

  @override
  String get navHome => 'Home';

  @override
  String get navDormitories => 'Dormitories';

  @override
  String get navDormList => 'My dormitories';

  @override
  String get navProfile => 'Profile';

  @override
  String get imageLoadFailed => 'Could not load image';

  @override
  String get exitAppTitle => 'Exit app';

  @override
  String get exitAppMessage => 'Do you want to exit the app?';

  @override
  String get exitAppConfirm => 'Exit';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirmTitle => 'Confirm log out';

  @override
  String get logoutConfirmMessage => 'Are you sure you want to log out?';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get passwordRequired => 'Please enter a password';

  @override
  String passwordTooShort(Object min) {
    return 'Password must be at least $min characters';
  }

  @override
  String get profileNoFullname => 'No name provided';

  @override
  String get profileNoUsername => 'No username';

  @override
  String get profileNoPhone => 'No phone number';

  @override
  String get profilePhotoConfirmTitle => 'Change profile photo';

  @override
  String get profilePhotoConfirmMessage =>
      'Are you sure you want to change your profile photo?';

  @override
  String get profilePhotoUploadFailed => 'Failed to upload profile photo';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileUsername => 'Username';

  @override
  String get profileFullname => 'Full name';

  @override
  String get profileFullnameHint => 'Enter your full name';

  @override
  String get profilePhoneHint => 'Enter a new phone number';

  @override
  String get profileIncomplete => 'Please fill in all fields';

  @override
  String get profileInvalidPhone => 'Please enter a 10-digit phone number';

  @override
  String get profileSaveConfirmTitle => 'Confirm changes';

  @override
  String get profileSaveConfirmMessage =>
      'Are you sure you want to save these changes?';

  @override
  String get profileSaved => 'Your profile has been updated';

  @override
  String get menuMyDormDetails => 'Your dormitory details';

  @override
  String get menuMyDorm => 'Your dormitory';

  @override
  String get menuReportIssue => 'Report an issue';

  @override
  String get accountInfoTitle => 'Account information';

  @override
  String get changePassword => 'Change password';

  @override
  String get passwordCurrent => 'Current password';

  @override
  String get passwordNew => 'New password';

  @override
  String get passwordConfirmNew => 'Confirm new password';

  @override
  String get passwordSameAsOld =>
      'The new password must differ from the current one';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String get passwordWrongCurrent => 'The current password is incorrect';

  @override
  String get passwordWeak => 'The new password is too weak';

  @override
  String get authTooManyRequests => 'Too many attempts. Please wait a moment';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeDarkMode => 'Dark mode';

  @override
  String get aboutTitle => 'About us';

  @override
  String get aboutAppTitle => 'About the app';

  @override
  String get aboutAppBody =>
      'Our app helps students book university dormitories quickly and easily. We are committed to giving our users the best possible service.';

  @override
  String get aboutVisionTitle => 'Vision and mission';

  @override
  String get aboutVisionBody =>
      'Our vision is to make booking a dormitory simple and convenient for students, through a quality service that meets their needs.';

  @override
  String get aboutFeaturesTitle => 'Key features';

  @override
  String get aboutFeaturesBody =>
      '• Find dormitories that match your needs\n• Book a dormitory online\n• Manage dormitory information\n• Contact dormitory owners directly';

  @override
  String get aboutTeamTitle => 'Our team';

  @override
  String get aboutTeamBody =>
      'Our team is made up of experienced developers and dedicated designers who work to create the best experience for our users.';

  @override
  String get aboutContactTitle => 'Contact us';

  @override
  String get aboutContactBody =>
      '• Email: support@dormapp.com\n• Phone: 123-456-7890\n• Follow us on social media: Facebook, Twitter, Instagram';

  @override
  String get issueType => 'Issue type';

  @override
  String get issueDescription => 'Details';

  @override
  String get issueAttachImages => 'Attach images';

  @override
  String get issueSubmit => 'Submit';

  @override
  String get issueSubmitted => 'Your report has been submitted';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'No notifications';

  @override
  String get notificationNewBooking => 'New booking';

  @override
  String get notificationCancellation => 'Booking cancelled';

  @override
  String get notificationConfirmed => 'Booking confirmed';

  @override
  String get notificationRejected => 'Booking rejected';

  @override
  String get labelTime => 'Time';

  @override
  String get timeJustNow => 'Just now';

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String timeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String timeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String get bookingErrorDormNotFound => 'The dormitory does not exist';

  @override
  String get bookingErrorUserNotInBookings =>
      'This user is not in the booking list';

  @override
  String get bookingAcceptTitle => 'Confirm booking';

  @override
  String get bookingAcceptMessage => 'Do you want to accept this tenant?';

  @override
  String get bookingAccepted => 'Booking confirmed; the tenant has moved in';

  @override
  String get bookingRejectTitle => 'Reject booking';

  @override
  String get bookingRejectMessage => 'Do you want to reject this tenant?';

  @override
  String get bookingReject => 'Reject';

  @override
  String get bookingRejected => 'Booking rejected';

  @override
  String get bookingRejectError => 'Failed to reject the booking';

  @override
  String get bookingListTitle => 'Bookings';

  @override
  String get bookingListEmpty => 'No bookings';

  @override
  String get bookingNoEmail => 'No email';

  @override
  String get bookingNoPhone => 'No phone number';

  @override
  String get bookingAcceptButton => 'Accept tenant';

  @override
  String get bookingRejectButton => 'Reject booking';

  @override
  String get chatOpen => 'Open chat';

  @override
  String get myBookingTitle => 'Your booking';

  @override
  String get myBookingNone => 'You have not booked a dormitory yet';

  @override
  String get myBookingCancel => 'Cancel booking';

  @override
  String get chatWithOwner => 'Chat with the owner';

  @override
  String get myBookingCancelTitle => 'Confirm cancellation';

  @override
  String get myBookingCancelMessage =>
      'Are you sure you want to cancel this booking?';

  @override
  String get myBookingCancelled => 'Your booking has been cancelled';

  @override
  String get tenantRemoveTitle => 'Confirm removal';

  @override
  String get tenantRemoveMessage => 'Enter your password to remove this tenant';

  @override
  String get labelPassword => 'Password';

  @override
  String get tenantRemoved => 'Tenant removed';

  @override
  String get passwordIncorrect => 'Incorrect password';

  @override
  String get tenantListTitle => 'Tenants';

  @override
  String get tenantsNoneInDorm => 'No tenants in this dormitory';

  @override
  String get chatMessageButton => 'Message';

  @override
  String get myDormTitle => 'Your dormitory details';

  @override
  String get myDormCurrent => 'Current dormitory';

  @override
  String get myDormNone => 'You do not have a dormitory right now';

  @override
  String get myDormInfo => 'Current dormitory information';

  @override
  String get chatOwnerButton => 'Chat with the owner';

  @override
  String get chatGroupButton => 'Open group chat';

  @override
  String get reviewDorm => 'Review dormitory';

  @override
  String get reviewWrite => 'Write a review';

  @override
  String get reviewHint => 'Write your review here';

  @override
  String get reviewSubmit => 'Submit review';

  @override
  String get reviewSaveError => 'Failed to save your review';

  @override
  String get reviewIncomplete => 'Please write a review and choose a rating';

  @override
  String get chatNoConversation => 'There is no conversation in this room yet';

  @override
  String get chatMessageMissing => 'This message no longer exists';

  @override
  String get chatNotOwnMessage => 'You can only delete your own messages';

  @override
  String get chatLockedOtherDevice =>
      'This message was encrypted for another device';

  @override
  String get chatLockedDecrypting => 'Decrypting...';

  @override
  String get chatLockedFailed => 'Could not decrypt';

  @override
  String get chatLockedEncrypted => 'Encrypted message';

  @override
  String chatSendFailed(Object error) {
    return 'Failed to send message: $error';
  }

  @override
  String get chatDeleteMessage => 'Delete message';

  @override
  String get chatMessageDeleted => 'Message deleted';

  @override
  String chatDeleteFailed(Object error) {
    return 'Failed to delete message: $error';
  }

  @override
  String get chatGroupTitle => 'Dormitory group';

  @override
  String get chatTenantTitle => 'Tenant';

  @override
  String get chatInputHint => 'Send a message...';

  @override
  String get chatEncryptedTooltip => 'Messages are end-to-end encrypted';

  @override
  String get chatNotEncryptedTooltip =>
      'Not encrypted yet (the other person needs to update the app)';

  @override
  String get loginTitle => 'Log in';

  @override
  String get register => 'Sign up';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get emailRequired => 'Please enter your email';

  @override
  String get emailInvalid => 'Please enter a valid email';

  @override
  String get emailHint => 'Enter your email';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get resetPasswordSent => 'A password reset email has been sent';

  @override
  String get loginInvalidCredentials => 'Incorrect email or password';

  @override
  String get loginNoRole => 'Your account type could not be found';

  @override
  String get loginNoRoute => 'There is no home page for this account type';

  @override
  String loginFailed(Object error) {
    return 'Login failed: $error';
  }

  @override
  String get chooseRoleTitle => 'Choose account type';

  @override
  String get roleUser => 'Student / tenant';

  @override
  String get roleOwner => 'Dormitory owner';

  @override
  String get emailInUse =>
      'This email is already in use. Please use another one';

  @override
  String get termsPageTitle => 'Terms and conditions';

  @override
  String get termsHeading => 'Terms and conditions of service';

  @override
  String get terms1Title => '1. Accurate dormitory information';

  @override
  String get terms1Body =>
      '  1.1 Users must provide accurate, up-to-date information about their dormitory, such as its name, address and contact number, and documents proving that they manage the dormitory or are authorised to do so.\n  1.2 Users must certify that all information they provide is true and is not intended to deceive or hide important facts.';

  @override
  String get terms2Title => '2. Verification';

  @override
  String get terms2Body =>
      '   2.1 The company may verify the information users provide, including by checking documents or contacting the relevant authorities.\n   2.2 If information is found to be inaccurate or false, the company may suspend the user\'s dormitory account and take legal action as appropriate.';

  @override
  String get terms3Title => '3. Legal requirements';

  @override
  String get terms3Body =>
      '   3.1 Users must comply with all laws and regulations that apply to running a dormitory, including local laws on dormitory businesses.\n   3.2 If a user provides false or misleading information, the company may take legal action for giving false information to an official under Section 137 of the Thai Criminal Code, punishable by up to six months\' imprisonment, a fine of up to 10,000 baht, or both.\n   3.3 The company may also sue for any damages caused by such actions.';

  @override
  String get terms4Title => '4. Cancellation or suspension';

  @override
  String get terms4Body =>
      '   4.1 The company may cancel or suspend a user\'s dormitory account immediately if the user breaches these terms.\n   4.2 A cancelled or suspended user loses access to all related services, and the account\'s data will be suspended or deleted under company policy.';

  @override
  String get terms5Title => '5. Acceptance';

  @override
  String get terms5Body =>
      '   5.1 By opening a dormitory account, the user confirms they have read and accepted all of the terms in this document.';

  @override
  String get termsAccept => 'Accept';

  @override
  String get registerCheckForm => 'Please check your information';

  @override
  String get registerAcceptTerms =>
      'You must accept the terms before signing up';

  @override
  String get registerTitle => 'Create an account';

  @override
  String get usernameRequired => 'Please enter a username';

  @override
  String get labelUsername => 'Username';

  @override
  String get fullnameRequired => 'Please enter your full name';

  @override
  String get phoneRequired => 'Please enter your phone number';

  @override
  String get phoneInvalid => 'Invalid phone number';

  @override
  String get emailFormatInvalid => 'Invalid email address';

  @override
  String get labelConfirmPassword => 'Confirm password';

  @override
  String get registerButton => 'Sign up';

  @override
  String get registerHaveAccount => 'Already have an account? Log in';

  @override
  String get adminSelectRole => 'Select role';

  @override
  String get adminUserList => 'User list';

  @override
  String get adminOwnerList => 'Owner list';

  @override
  String get adminUserDetails => 'User details';

  @override
  String get adminEditUser => 'Edit user';

  @override
  String get adminUserUpdated => 'User updated';

  @override
  String get adminDeleteUserTitle => 'Confirm deletion';

  @override
  String get adminDeleteUserMessage =>
      'Are you sure you want to delete this user?';

  @override
  String get adminUserDeleted => 'User deleted';

  @override
  String adminUserDeleteError(Object error) {
    return 'Failed to delete user: $error';
  }

  @override
  String get adminNoUsers => 'No users found';

  @override
  String get adminNoOwners => 'No owners found';

  @override
  String get labelRole => 'Role';

  @override
  String get labelName => 'Name';

  @override
  String get issuesTitle => 'Submitted issues';

  @override
  String get issueDetailsTitle => 'Issue details';

  @override
  String get issueNone => 'No issues submitted';

  @override
  String get issueLabel => 'Issue';

  @override
  String get issueSubmittedBy => 'Submitted by';

  @override
  String get issueSubmittedOn => 'Submitted on';

  @override
  String get labelUserId => 'User ID';

  @override
  String get issueAttachedImages => 'Attached images';

  @override
  String get issueNoImages => 'No images attached';

  @override
  String get selectItemHint => 'Select an item on the left to see its details';
}
