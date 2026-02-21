// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get annoymousName => 'สมชาย';

  @override
  String get counterAppBarTitle => 'นับเลข';

  @override
  String greeting(String name) {
    return 'สวัสดี, $name!';
  }

  @override
  String get login => 'เข้าสู่ระบบ';

  @override
  String get welcomeTo => 'ยินดีต้อนรับสู่';

  @override
  String get walkwing => 'WalkWing';

  @override
  String get continueWithLine => 'ดำเนินการต่อด้วย Line';

  @override
  String get continueWithGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get continueWithApple => 'ดำเนินการต่อด้วย Apple';

  @override
  String get signUp => 'สมัครสมาชิก';

  @override
  String get failedToLogin => 'เข้าสู่ระบบไม่สำเร็จ';

  @override
  String get email => 'อีเมล';

  @override
  String get enterYourEmail => 'กรอกอีเมลของคุณ';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get enterYourPassword => 'กรอกรหัสผ่านของคุณ';

  @override
  String get confirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get enterYourPasswordAgain => 'กรอกรหัสผ่านอีกครั้ง';

  @override
  String get passwordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get changeLanguages => 'เปลี่ยนภาษา';

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get termsAndConditions => 'ข้อกำหนดและเงื่อนไข';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get success => 'สำเร็จ';

  @override
  String get empty => 'ว่าง';

  @override
  String get badge => 'ป้าย';

  @override
  String get registration => 'การลงทะเบียน';

  @override
  String get account => 'บัญชี';

  @override
  String get personal => 'ข้อมูลส่วนบุคคล';

  @override
  String get review => 'ตรวจสอบ';

  @override
  String get back => 'กลับ';

  @override
  String get next => 'ถัดไป';

  @override
  String get submit => 'ส่ง';

  @override
  String get submitting => 'กำลังส่ง...';

  @override
  String get username => 'ชื่อผู้ใช้';

  @override
  String get enterYourUsername => 'กรอกชื่อผู้ใช้ของคุณ';

  @override
  String get firstName => 'ชื่อจริง';

  @override
  String get enterYourFirstName => 'กรอกชื่อจริงของคุณ';

  @override
  String get lastName => 'นามสกุล';

  @override
  String get enterYourLastName => 'กรอกนามสกุลของคุณ';

  @override
  String get phoneNumber => 'หมายเลขโทรศัพท์';

  @override
  String get enterYourPhoneNumber => 'กรอกหมายเลขโทรศัพท์ของคุณ';

  @override
  String get country => 'ประเทศ';

  @override
  String get searchCountry => 'ค้นหาประเทศ';

  @override
  String get province => 'จังหวัด';

  @override
  String get district => 'อำเภอ';

  @override
  String get subdistrict => 'ตำบล';

  @override
  String get zipCode => 'รหัสไปรษณีย์';

  @override
  String get address => 'ที่อยู่';

  @override
  String get enterYourFullAddress => 'กรอกที่อยู่ของคุณ';

  @override
  String get gender => 'เพศ';

  @override
  String get selectGender => 'เลือกเพศ';

  @override
  String get birthDate => 'วันเกิด';

  @override
  String get birthDateMustBeInThePast => 'วันเกิดต้องเป็นวันที่ผ่านมาแล้ว';

  @override
  String get passwordMustHaveDigitUppercaseAndLowercase =>
      'รหัสผ่านต้องมีตัวเลข ตัวพิมพ์ใหญ่ และตัวพิมพ์เล็ก มากกว่า 8 ตัวอักษร';

  @override
  String get successfullyRegistered => 'ลงทะเบียนสำเร็จ';

  @override
  String get continueToOtpVerification => 'ดำเนินการต่อเพื่อยืนยัน OTP';

  @override
  String get failedToRegister => 'ลงทะเบียนไม่สำเร็จ';

  @override
  String get history => 'ประวัติ';

  @override
  String get filterByDate => 'กรองตามวันที่';

  @override
  String get carbonPoints => 'คะแนนคาร์บอน';

  @override
  String get received => 'ได้รับ';

  @override
  String get home => 'หน้าหลัก';

  @override
  String get campaigns => 'แคมเปญ';

  @override
  String get challenges => 'ความท้าทาย';

  @override
  String get gashapons => 'กาชาปอง';

  @override
  String get shops => 'ร้านค้า';

  @override
  String get failedToLoadProfileData => 'โหลดข้อมูลโปรไฟล์ไม่สำเร็จ';

  @override
  String get failedToCaptureImage => 'ถ่ายภาพไม่สำเร็จ';

  @override
  String get failedToSelectImage => 'เลือกภาพไม่สำเร็จ';

  @override
  String get profilePictureUpdatedSuccessfully => 'อัปเดตรูปโปรไฟล์สำเร็จ';

  @override
  String get failedToUpdateProfilePicture => 'อัปเดตรูปโปรไฟล์ไม่สำเร็จ';

  @override
  String get failedToUploadProfilePicture => 'อัปโหลดรูปโปรไฟล์ไม่สำเร็จ';

  @override
  String get profilePictureRemovedSuccessfully => 'ลบรูปโปรไฟล์สำเร็จ';

  @override
  String get failedToRemoveProfilePicture => 'ลบรูปโปรไฟล์ไม่สำเร็จ';

  @override
  String get passwordChangedSuccessfully => 'เปลี่ยนรหัสผ่านสำเร็จ';

  @override
  String get failedToChangePassword => 'เปลี่ยนรหัสผ่านไม่สำเร็จ';

  @override
  String get displayBadgesUpdatedSuccessfully => 'อัปเดตป้ายแสดงผลสำเร็จ';

  @override
  String get failedToUpdateDisplayBadges => 'อัปเดตป้ายแสดงผลไม่สำเร็จ';

  @override
  String get failedToLogout => 'ออกจากระบบไม่สำเร็จ';

  @override
  String get formIsNotInitializedProperly => 'ฟอร์มไม่ได้เริ่มต้นอย่างถูกต้อง';

  @override
  String get validationError => 'ข้อผิดพลาดในการตรวจสอบ';

  @override
  String get pleaseFixTheErrorsInTheFormBeforeSaving =>
      'กรุณาแก้ไขข้อผิดพลาดในฟอร์มก่อนบันทึก';

  @override
  String get addressInformationUpdatedSuccessfully =>
      'อัปเดตข้อมูลที่อยู่สำเร็จ';

  @override
  String get failedToUpdateAddressInformation => 'อัปเดตข้อมูลที่อยู่ไม่สำเร็จ';

  @override
  String get anUnexpectedErrorOccurred => 'เกิดข้อผิดพลาดที่ไม่คาดคิด';

  @override
  String get accountInformationUpdatedSuccessfully => 'อัปเดตข้อมูลบัญชีสำเร็จ';

  @override
  String get failedToUpdateAccountInformation => 'อัปเดตข้อมูลบัญชีไม่สำเร็จ';

  @override
  String get failedToRequestToRedeemItem => 'ขอแลกไอเทมไม่สำเร็จ';

  @override
  String get failedToRequestToShipItem => 'ขอจัดส่งไอเทมไม่สำเร็จ';

  @override
  String get notificationsEnabledSuccessfully => 'เปิดการแจ้งเตือนสำเร็จ';

  @override
  String get notificationsDisabledSuccessfully => 'ปิดการแจ้งเตือนสำเร็จ';

  @override
  String get thisLanguageWillBeAvailableSoon => 'ภาษานี้จะพร้อมใช้งานเร็วๆ นี้';

  @override
  String get languageChangedSuccessfully => 'เปลี่ยนภาษาสำเร็จ';

  @override
  String get failedToChangeLanguage => 'เปลี่ยนภาษาไม่สำเร็จ';

  @override
  String get selectTag => 'เลือกป้าย';

  @override
  String get selectAvailableTag => 'เลือกป้ายที่มีอยู่';

  @override
  String get tagName => 'ชื่อป้าย';

  @override
  String get save => 'บันทึก';

  @override
  String get failedToLoadAvailableTags => 'โหลดป้ายที่มีอยู่ไม่สำเร็จ';

  @override
  String get pleaseSelectATag => 'กรุณาเลือกป้าย';

  @override
  String get tagUpdatedSuccessfully => 'อัปเดตป้ายสำเร็จ';

  @override
  String get failedToUpdateTag => 'อัปเดตป้ายไม่สำเร็จ';

  @override
  String get requiredFieldMarker => ' *';

  @override
  String get pointsClaimed => 'ได้รับคะแนนแล้ว!';

  @override
  String get congratulations => 'ยินดีด้วย!!';

  @override
  String get youveReceived => 'คุณได้รับ';

  @override
  String get wwPoints => 'คะแนน \$WW';

  @override
  String get backToHomepage => 'กลับสู่หน้าหลัก';

  @override
  String get claimFailed => 'เคลมไม่สำเร็จ';

  @override
  String welcomeUser(String username) {
    return 'ยินดีต้อนรับ $username';
  }

  @override
  String get otp => 'OTP';

  @override
  String get todaysSteps => 'จำนวนก้าวเดินวันนี้';

  @override
  String get canBeConvertedInto => 'สามารถแปลงเป็น';

  @override
  String get steps => 'ก้าว';

  @override
  String get didYouReceivedYourPointsToday => 'คุณได้รับคะแนนวันนี้หรือยัง?';

  @override
  String get claimYourPoints => 'รับคะแนนของคุณ';

  @override
  String get missedADayClaimPastPoints => 'ลิมรับเหรียญ? รับคะแนนที่ผ่านมา';

  @override
  String get claimMissed => 'รับย้อนหลัง';

  @override
  String get dailyCarbonReduction => 'การลดคาร์บอนรายวัน (g)';

  @override
  String get caloriesBurnedToday => 'แคลอรี่ที่เผาผลาญวันนี้ (Cal)';

  @override
  String get highlightChallenges => 'ความท้าทายเด่น';

  @override
  String get challengeName => 'ชื่อความท้าทาย';

  @override
  String get dontMissOutClaimYourPoints =>
      'อย่าพลาด! รับคะแนนของคุณ,\nสำหรับ 3 วันที่ผ่านมา';

  @override
  String get stepWalked => 'ก้าวเดิน';

  @override
  String get claimed => 'รับแล้ว';

  @override
  String get willReceived => 'จะได้รับ';

  @override
  String get wwPoint => 'คะแนน \$WW';

  @override
  String get cannotConvertToWwPoint => 'ไม่สามารถแปลงเป็นคะแนน WW';

  @override
  String get profile => 'โปรไฟล์';

  @override
  String get joinHistory => 'ประวัติการเข้าร่วม';

  @override
  String get addBadge => 'เพิ่มป้าย';

  @override
  String get totalSteps => 'ก้าวเดินทั้งหมด';

  @override
  String get accountInformation => 'ข้อมูลบัญชี';

  @override
  String get name => 'ชื่อ';

  @override
  String get surname => 'นามสกุล';

  @override
  String get addressInformation => 'ข้อมูลที่อยู่';

  @override
  String get addressLine1 => 'ที่อยู่บรรทัดที่ 1';

  @override
  String get addressLine2 => 'ที่อยู่บรรทัดที่ 2';

  @override
  String get city => 'เมือง';

  @override
  String get stateProvince => 'รัฐ / จังหวัด';

  @override
  String get zipPostalCode => 'รหัสไปรษณีย์';

  @override
  String get logout => 'ออกจากระบบ';

  @override
  String get logoutConfirmation => 'คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบ?';

  @override
  String get downloadCatalog => 'ดาวน์โหลดแคตตาล็อก';

  @override
  String get shop => 'ร้านค้า';

  @override
  String get whatAreYouLookingFor => 'คุณกำลังมองหาอะไร?';

  @override
  String get error => 'ข้อผิดพลาด';

  @override
  String get retry => 'ลองใหม่';

  @override
  String get noFilteredShopsAvailable => 'ไม่มีร้านค้าที่กรองแล้ว';

  @override
  String get claim => 'รับ';

  @override
  String get getCoins => 'รับเหรียญ';

  @override
  String get intro => 'แนะนำ';

  @override
  String get video => 'วิดีโอ';

  @override
  String get continueButton => 'ดำเนินการต่อ';

  @override
  String get comingSoon => 'เร็วๆ นี้';

  @override
  String get carbonPointsWithSymbol => 'คะแนนคาร์บอน (\$CC)';

  @override
  String get notificationsEnabled => 'การแจ้งเตือนเปิดใช้งานอยู่';

  @override
  String get notificationsDisabled => 'การแจ้งเตือนปิดใช้งานอยู่';

  @override
  String get enable => 'เปิดใช้งาน';

  @override
  String get disable => 'ปิดใช้งาน';

  @override
  String get notificationsEnabledSuccess => 'เปิดใช้งานการแจ้งเตือนสำเร็จ';

  @override
  String get notificationsDisabledSuccess => 'ปิดใช้งานการแจ้งเตือนสำเร็จ';

  @override
  String get failedToUpdateNotificationSettings =>
      'ไม่สามารถอัปเดตการตั้งค่าการแจ้งเตือนได้';

  @override
  String get deleteAccount => 'ลบบัญชี';

  @override
  String get deleteAccountTitle => 'ลบบัญชี';

  @override
  String get deleteAccountWarning =>
      'คำเตือน: การกระทำนี้ไม่สามารถย้อนกลับได้ ข้อมูลทั้งหมดของคุณจะถูกลบอย่างถาวร';

  @override
  String get deleteAccountNow => 'ลบบัญชีตอนนี้';

  @override
  String get failedToDeleteAccount => 'ลบบัญชีไม่สำเร็จ';

  @override
  String get areYouSure => 'คุณแน่ใจหรือไม่?';

  @override
  String get deleteAccountConfirmation =>
      'บัญชีของคุณจะสูญหายและไม่สามารถกู้คืนได้!';

  @override
  String get yes => 'ใช่';

  @override
  String get no => 'ไม่';

  @override
  String get contact => 'ติดต่อ';

  @override
  String get socialMedia => 'โซเชียลมีเดีย';

  @override
  String get url => 'ลิงก์';

  @override
  String get copySuccess => 'คัดลอกสำเร็จ';

  @override
  String get close => 'ปิด';

  @override
  String get noDataAvailable => 'ไม่มีข้อมูล';

  @override
  String get welcome => 'ยินดีต้อนรับ';

  @override
  String get to => 'สู่';

  @override
  String get welcomeToWalkwing => 'ยินดีต้อนรับสู่ WalkWing';

  @override
  String errorLoadingIntroductions(String error) {
    return 'เกิดข้อผิดพลาดในการโหลดบทนำ: $error';
  }

  @override
  String get healthPermissionRequired => 'ต้องการสิทธิ์สุขภาพ';

  @override
  String get healthPermissionDescription =>
      'เพื่อให้แอปสามารถติดตามก้าวเดินและมอบประสบการณ์ที่ดีที่สุด เราต้องการสิทธิ์ในการเข้าถึงข้อมูลสุขภาพของคุณ โปรดอนุญาตสิทธิ์สุขภาพในการตั้งค่า';

  @override
  String get enableHealthPermission => 'เปิดใช้งานสิทธิ์สุขภาพ';

  @override
  String get enableHealthInstructions =>
      'ไปที่ การตั้งค่า > แอป > WalkWing > เปิดใช้งานสิทธิ์สุขภาพ';

  @override
  String get openHealthSettings => 'ไปที่การตั้งค่าสุขภาพ';

  @override
  String get healthConnect => 'Health Connect';

  @override
  String get deviceNotSupported => 'อุปกรณ์ไม่รองรับ';

  @override
  String get deviceNotSupportedDescription =>
      'อุปกรณ์ของคุณไม่รองรับ Health Connect ซึ่งจำเป็นสำหรับการติดตามก้าวเดินในแอป WalkWing';

  @override
  String get healthConnectInstallRequired => 'ต้องติดตั้ง Health Connect';

  @override
  String get healthConnectInstallDescription =>
      'แอป WalkWing จำเป็นต้องใช้ Health Connect เป็นตัวกลางในการอ่านข้อมูลก้าวเดิน จากแอปสุขภาพในเครื่อง เช่น Google Fit หรือ Samsung Health';

  @override
  String get healthConnectInstallStep1 =>
      'ตรวจสอบให้แน่ใจว่าคุณมีแอปสุขภาพ เช่น Google Fit หรือ Samsung Health ติดตั้งอยู่ในอุปกรณ์ของคุณ';

  @override
  String get healthConnectInstallStep2 =>
      'กดปุ่ม \"ติดตั้ง Health Connect\" ด้านล่าง หรือไปที่ Google Play Store เพื่อดาวน์โหลดและติดตั้งแอป';

  @override
  String get healthConnectInstallStep3 =>
      'เปิดแอป Health Connect และอนุญาตให้แอป WalkWing เข้าถึงข้อมูลก้าวเดิน';

  @override
  String get healthConnectInstallStep4 => 'กลับมาที่แอป WalkWing';

  @override
  String get installHealthConnect => 'ติดตั้ง Health Connect';

  @override
  String get alreadyInstalledTryAgain => 'ฉันติดตั้งแล้ว ลองอีกครั้ง';

  @override
  String get androidHealthPermissionRequired => 'ต้องเปิดสิทธิ์ข้อมูลก้าวเดิน';

  @override
  String get androidHealthPermissionDescription =>
      'แม้จะมี Google Fit แล้ว แอปต้องได้รับสิทธิ์ผ่าน Health Connect ก่อนจึงจะอ่านข้อมูลได้';

  @override
  String get androidHealthPermissionStep1 => 'เปิดแอป Health Connect';

  @override
  String get androidHealthPermissionStep2 => 'ไปที่ App permissions';

  @override
  String get androidHealthPermissionStep3 => 'เลือก Walkwing';

  @override
  String get androidHealthPermissionStep4 => 'เปิดสิทธิ์ Steps';

  @override
  String get iosHealthPermissionRequired => 'ต้องเปิดสิทธิ์ใน Health';

  @override
  String get iosHealthPermissionDescription =>
      'แอปต้องได้รับอนุญาตจาก Apple Health';

  @override
  String get iosHealthPermissionStep1 => 'เปิดแอป Health';

  @override
  String get iosHealthPermissionStep2 => 'ไปที่ Profile > Apps';

  @override
  String get iosHealthPermissionStep3 => 'เลือก Walkwing';

  @override
  String get iosHealthPermissionStep4 => 'เปิดสิทธิ์ Steps';

  @override
  String get requestPermission => 'ขออนุญาต';

  @override
  String get openSettings => 'ไปที่ตั้งค่า';

  @override
  String get healthConnectSetupSuccess => 'เชื่อมต่อสำเร็จ';

  @override
  String get healthConnectSetupSuccessDescription =>
      'แอป WalkWing สามารถอ่านข้อมูลการก้าวเดินของคุณได้แล้ว คุณสามารถเริ่มต้นรับคะแนนจากการเดินได้ทันที!';

  @override
  String get getStarted => 'เริ่มต้นใช้งาน';

  @override
  String get errorOccur => 'เกิดข้อผิดพลาด';

  @override
  String get unknownError => 'เกิดข้อผิดพลาดที่ไม่ทราบสาเหตุ กรุณาลองอีกครั้ง';

  @override
  String get forgotPassword => 'ลืมรหัสผ่าน?';

  @override
  String get register => 'ลงทะเบียน';

  @override
  String get createAccount => 'สร้างบัญชี';

  @override
  String get orContinueWith => 'หรือดำเนินการต่อด้วย';

  @override
  String get orRegisterWith => 'หรือลงทะเบียนด้วย';

  @override
  String get signInWithGoogle => 'เข้าสู่ระบบด้วย Google';

  @override
  String get signUpWithGoogle => 'ลงทะเบียนด้วย Google';

  @override
  String get signInWithApple => 'เข้าสู่ระบบด้วย Apple';

  @override
  String get signUpWithApple => 'ลงทะเบียนด้วย Apple';

  @override
  String get chooseAUsername => 'เลือกชื่อผู้ใช้';

  @override
  String get createAPassword => 'สร้างรหัสผ่าน';

  @override
  String get confirmYourPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get registrationSuccessfulPleaseLogin =>
      'ลงทะเบียนสำเร็จ กรุณาเข้าสู่ระบบ';

  @override
  String get youMustAcceptTermsToContinue =>
      'คุณต้องยอมรับเงื่อนไขเพื่อดำเนินการต่อ';

  @override
  String get passwordValidationError =>
      'รหัสผ่านต้องมีอย่างน้อย 8 ตัวอักษร, มีตัวพิมพ์เล็ก, ตัวพิมพ์ใหญ่ และตัวเลขอย่างน้อย 1 ตัว';

  @override
  String get weak => 'อ่อน';

  @override
  String get fair => 'ปานกลาง';

  @override
  String get strong => 'แข็งแรง';

  @override
  String get stepsToGoal => 'ก้าวเพื่อเป้าหมาย';

  @override
  String get availableToClaim => 'กดรับได้';

  @override
  String get coins => 'เหรียญ';

  @override
  String get wwCoins => 'WW Coins';

  @override
  String get ccCoins => 'CC Coins';

  @override
  String get caloriesLabel => 'แคลอรี่';

  @override
  String get co2eLabel => 'CO2e';

  @override
  String get campaignsHighlights => 'ไฮไลท์แคมเปญ';

  @override
  String get seeAll => 'ดูทั้งหมด';

  @override
  String get challengesHighlights => 'ไฮไลท์ท้าชิง';

  @override
  String get joinNow => 'เข้าร่วมตอนนี้';

  @override
  String get exploreThailand => 'สำรวจประเทศไทย!';

  @override
  String get discoverAmazingDestinations => 'ค้นพบจุดหมายปลายทางที่น่าสนใจ';

  @override
  String get mission => 'ภารกิจ';

  @override
  String get trip => 'ทริป';

  @override
  String get coinHistory => 'ประวัติเหรียญ';

  @override
  String get collectionBag => 'กระเป๋าสะสม';

  @override
  String get statsHistory => 'ประวัติสถิติ';

  @override
  String get coinAndStatsHistory => 'ประวัติเหรียญ และ สถิติ';

  @override
  String get transactionMintStep => 'เดินสะสม';

  @override
  String get transactionGashapon => 'ตู้กาชาปอง';

  @override
  String get transactionShop => 'ซื้อของใน Shop';

  @override
  String get transactionCampaign => 'แคมเปญ';

  @override
  String get transactionMission => 'ภารกิจ';

  @override
  String get transactionCoinList => 'รายการเหรียญ';

  @override
  String get transactionSubtitleStep => 'จากการเดิน';

  @override
  String get transactionSubtitleSuccess => 'ทำรายการสำเร็จ';

  @override
  String get unclaimedItems => 'รายการที่ยังไม่ได้เคลม';

  @override
  String get daysAgo => 'วันที่แล้ว';

  @override
  String get claimBackRate => 'สามารถเคลมย้อนหลังได้ที่อัตรา 50%';

  @override
  String get noTransactionHistory => 'ไม่พบประวัติรายการ';

  @override
  String get allPointsClaimed =>
      'คุณได้รับคะแนนครบแล้ว! ไม่มีรายการย้อนหลังที่ต้องเคลม';

  @override
  String get reduceCarbon => 'ลดคาร์บอน';

  @override
  String get burnCalories => 'เผาผลาญแคลอรี่';

  @override
  String get week => 'สัปดาห์';

  @override
  String get month => 'เดือน';

  @override
  String get noData => 'ยังไม่มีข้อมูล';

  @override
  String get accountSettings => 'ตั้งค่าบัญชี';

  @override
  String get language => 'ภาษา';

  @override
  String get selectLanguageYouPrefer => 'เลือกภาษาที่คุณต้องการ';

  @override
  String get pushNotifications => 'แจ้งเตือนแบบ Push';

  @override
  String get receiveNotificationsAboutActivities =>
      'รับการแจ้งเตือนเกี่ยวกับกิจกรรม';

  @override
  String get privacyAndSecurity => 'ความเป็นส่วนตัวและความปลอดภัย';

  @override
  String get locationTracking => 'ติดตามตำแหน่ง';

  @override
  String get allowAccessToYourLocationForActivities =>
      'อนุญาตให้เข้าถึงตำแหน่งสำหรับกิจกรรม';

  @override
  String get termsAndConditionsPolicy => 'ข้อกำหนดและเงื่อนไข';

  @override
  String get privacyPolicyAndTermsOfUse =>
      'นโยบายความเป็นส่วนตัวและข้อกำหนดการใช้งาน';

  @override
  String get termsOfService => 'ข้อกำหนดการใช้บริการ';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get iAgreeToThe => 'ฉันยอมรับ';

  @override
  String get andText => ' และ ';

  @override
  String get helpAndSupport => 'ความช่วยเหลือและการสนับสนุน';

  @override
  String get contactSupport => 'ติดต่อฝ่ายสนับสนุน';

  @override
  String get recommendApp => 'แนะนำแอป';

  @override
  String get dangerZone => 'โซนอันตราย';

  @override
  String get deleteAccountAndAllDataPermanently =>
      'ลบบัญชีและข้อมูลทั้งหมดอย่างถาวร';

  @override
  String get searchByShopName => 'ค้นหาตามชื่อร้าน...';

  @override
  String get selectLocation => 'เลือกสถานที่';

  @override
  String get shopWithUs => 'ช้อปกับเรา!';

  @override
  String get specialDiscountsForMembers => 'ส่วนลดพิเศษสำหรับสมาชิก';

  @override
  String get noItemsAvailable => 'ไม่มีสินค้า';

  @override
  String stockCount(int count) {
    return 'คงเหลือ: $count';
  }

  @override
  String get buy => 'ซื้อ';

  @override
  String get confirmPurchase => 'ยืนยันการซื้อ';

  @override
  String get wwPrice => 'ราคา WW';

  @override
  String get ccPrice => 'ราคา CC';

  @override
  String get currentBalance => 'ยอดคงเหลือ';

  @override
  String get balanceAfterPurchase => 'ยอดคงเหลือ\nหลังซื้อ';

  @override
  String get balanceCarbonAfterPurchase => 'ยอด Carbon คงเหลือ\nหลังซื้อ';

  @override
  String get confirm => 'ยืนยัน';

  @override
  String get insufficientBalance => 'ยอดเงินไม่เพียงพอ';

  @override
  String get purchaseSuccessful => 'ซื้อสำเร็จ';

  @override
  String get purchaseComplete => 'การซื้อเสร็จสิ้น!';

  @override
  String get itemAddedSuccessfully => 'เพิ่มสินค้าของคุณเรียบร้อยแล้ว';

  @override
  String get done => 'เสร็จ';

  @override
  String get free => 'ฟรี';

  @override
  String failedToPurchaseItem(String error) {
    return 'ไม่สามารถซื้อสินค้าได้: $error';
  }

  @override
  String get backpack => 'กระเป๋า';

  @override
  String get backpackShopItems => 'ของที่แลกจากร้าน';

  @override
  String get backpackGashaponRewards => 'ของจากกาชาปอง';

  @override
  String get backpackSearchHint => 'คุณกำลังมองหาอะไร?';

  @override
  String get backpackHowItWorks => 'ระบบทำงานยังไง?';

  @override
  String get backpackRedeemMethod => 'วิธีรับของ';

  @override
  String get backpackShippingStatus => 'สถานะการจัดส่ง';

  @override
  String get backpackFilterAll => 'ทั้งหมด';

  @override
  String get backpackShopTab => 'ของจากร้าน';

  @override
  String get backpackGashaponTab => 'ของจากกาชา';

  @override
  String get backpackErrorLoadingItems => 'เกิดข้อผิดพลาดในการโหลดสินค้า';

  @override
  String get backpackErrorLoadingRewards => 'เกิดข้อผิดพลาดในการโหลดของรางวัล';

  @override
  String get backpackRetry => 'ลองใหม่';

  @override
  String get backpackNoItemsFound => 'ไม่พบสินค้า';

  @override
  String get backpackNoRewardsFound => 'ไม่พบของรางวัล';

  @override
  String get backpackStatusRedeemed => 'รับของแล้ว';

  @override
  String get backpackStatusReadyToRedeem => 'พร้อมรับของ';

  @override
  String get backpackDeliveryShipping => 'จัดส่งถึงที่';

  @override
  String get backpackDeliveryPickup => 'รับที่จุดแลก';

  @override
  String backpackPurchasedAt(String date) {
    return 'แลกเมื่อ: $date';
  }

  @override
  String backpackPickupLocation(String location) {
    return 'จุดรับของ: $location';
  }

  @override
  String backpackRedeemedAt(String date) {
    return 'รับของแล้วเมื่อ $date';
  }

  @override
  String get backpackRedeemedLabel => 'รับของแล้ว';

  @override
  String backpackTrackingNo(String trackingNumber) {
    return 'Tracking No. $trackingNumber';
  }

  @override
  String get backpackEnterAddress => 'กรอกที่อยู่จัดส่ง';

  @override
  String get backpackRequestToShip => 'ขอจัดส่งของรางวัล';

  @override
  String get backpackSelfRedeem => 'รับของด้วยตัวเอง';

  @override
  String get backpackShowQrCode => 'แสดง QR Code รับของ';

  @override
  String get backpackRedeemCode => 'รหัสรับของ';

  @override
  String get backpackEnterAddressTitle => 'กรุณากรอกที่อยู่';

  @override
  String get backpackEnterAddressContent =>
      'กรุณากรอกที่อยู่จัดส่งก่อนขอจัดส่งของรางวัล';

  @override
  String get backpackEnterAddressButton => 'กรอกที่อยู่';

  @override
  String get backpackCancel => 'ยกเลิก';

  @override
  String get backpackConfirmShipping => 'ยืนยันการจัดส่ง';

  @override
  String get backpackConfirmShippingContent =>
      'คุณต้องการขอจัดส่งของรางวัลนี้ใช่หรือไม่?';

  @override
  String get backpackConfirm => 'ยืนยัน';

  @override
  String get backpackShippingSuccess => 'ขอจัดส่งสำเร็จ';

  @override
  String get backpackConfirmRedeem => 'ยืนยันการรับของ';

  @override
  String get backpackRedeemConditionWarning =>
      'กรุณาอ่านเงื่อนไขการรับของก่อนดำเนินการ';

  @override
  String get backpackBackToList => 'กลับหน้ารายการ';

  @override
  String get backpackUnknownLocation => 'ไม่ระบุสถานที่';

  @override
  String get backpackShowQrCodeInstruction =>
      'แสดง QR Code นี้ให้พนักงานเพื่อรับของที่';

  @override
  String get backpackClose => 'ปิด';

  @override
  String get backpackFailedToGenerateQr => 'ไม่สามารถสร้าง QR Code ได้';

  @override
  String get backpackNotAvailable => 'N/A';

  @override
  String get shippingStatusWaiting => 'รอดำเนินการจัดส่ง';

  @override
  String get shippingStatusInProgress => 'กำลังจัดส่ง';

  @override
  String get shippingStatusCompleted => 'จัดส่งสำเร็จ';

  @override
  String get shippingStatusRequested => 'ขอจัดส่งแล้ว';

  @override
  String get redeemMethodSelf => 'รับของด้วยตัวเอง';

  @override
  String get redeemMethodStaff => 'รับของที่พนักงาน';

  @override
  String get redeemMethodShippable => 'สินค้าจัดส่ง';

  @override
  String get redeemMethodUnredeemable => 'ไม่สามารถรับได้';

  @override
  String get saveFile => 'บันทึกไฟล์';

  @override
  String get fileSavedSuccessfully => 'บันทึกไฟล์ไปที่ดาวน์โหลดแล้ว';

  @override
  String get failedToSaveFile => 'บันทึกไฟล์ไม่สำเร็จ';

  @override
  String get challengeNotFound => 'ยังไม่มีชาเลนจ์ในขณะนี้';

  @override
  String get highlights => 'ไฮไลท์';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get missionWalk => 'ภารกิจ';

  @override
  String get tripWalk => 'ทริป';

  @override
  String get cityWalk => 'เมือง';

  @override
  String get registrationDate => 'วันที่ลงทะเบียน';

  @override
  String get campaignDate => 'วันที่เริ่มแคมเปญ';

  @override
  String get location => 'สถานที่';

  @override
  String get participants => 'ผู้เข้าร่วม';

  @override
  String get rewards => 'รางวัล';

  @override
  String get aboutThisCampaign => 'เกี่ยวกับแคมเปญนี้';

  @override
  String get walkingRoute => 'เส้นทางการเดิน';

  @override
  String get followThisPathForBestExperience =>
      'เดินตามเส้นทางนี้เพื่อประสบการณ์ที่ดีที่สุด';

  @override
  String get completeMissionAlongTheRouteToEarnRewards =>
      'ทำภารกิจตามเส้นทางเพื่อรับรางวัล';

  @override
  String get stops => 'จุดแวะ';

  @override
  String get missions => 'ภารกิจ';

  @override
  String get required => 'จำเป็น';

  @override
  String rollAmount(int count) {
    return '$count ครั้ง';
  }

  @override
  String get organizedBy => 'จัดโดย';

  @override
  String get startingFrom => 'ราคาเริ่มต้นที่';

  @override
  String get registerDisabledBefore => 'ยังไม่เปิดให้ลงทะเบียน';

  @override
  String get registerEnabled => 'ลงทะเบียน';

  @override
  String get buyTicket => 'ซื้อบัตรเข้าร่วม';

  @override
  String get registerExpired => 'หมดเขตรับสมัคร';

  @override
  String get joinedDisabledBefore => 'แคมเปญยังไม่เริ่ม';

  @override
  String get joinedEnabled => 'เข้าร่วมแคมเปญ';

  @override
  String get joinedExpired => 'แคมเปญสิ้นสุดแล้ว';

  @override
  String campaignStartsOn(String date) {
    return 'แคมเปญเริ่มวันที่ $date';
  }

  @override
  String registrationOpensOn(String date) {
    return 'เปิดให้ลงทะเบียนวันที่ $date';
  }

  @override
  String missionsCompleted(int completed, int total) {
    return 'เสร็จสิ้นไปแล้ว $completed จาก $total';
  }

  @override
  String get claimMyRewards => 'รับรางวัล!';

  @override
  String get viewMyRewards => 'ดูรางวัลที่ได้รับ';

  @override
  String get completedAllMissions => 'คุณทำภารกิจทั้งหมดสำเร็จแล้ว';

  @override
  String get rolls => 'สุ่ม';

  @override
  String remainingRolls(int count) {
    return 'สุ่มที่เหลือ $count ครั้ง';
  }

  @override
  String get gashaponMachineTickets => 'ตั๋วสุ่มกาชาปอง';

  @override
  String get goToGashapons => 'ไปที่กาชาปอง';

  @override
  String get noMissionsAvailable => 'ไม่มีภารกิจในขณะนี้';

  @override
  String missionOf(int number, int total) {
    return 'ภารกิจที่ $number จาก $total';
  }

  @override
  String get swipeToBrowseMissions => 'ปัดเพื่อดูภารกิจถัดไป/ก่อนหน้า';

  @override
  String get missionTypeScanQr => 'สแกน QR';

  @override
  String get missionTypeQuestion => 'ตอบคำถาม';

  @override
  String get missionRequiredLabel => 'จำเป็น';

  @override
  String get missionCompletedLabel => 'สำเร็จ';

  @override
  String get typeYourAnswerHere => 'พิมพ์คำตอบของคุณที่นี่...';

  @override
  String get unknownLocation => 'ไม่ระบุสถานที่';

  @override
  String get questionMission => 'ภารกิจคำถาม';

  @override
  String get yourAnswer => 'คำตอบของคุณ';

  @override
  String get submitAnswer => 'ส่งคำตอบ';

  @override
  String get scanQrCode => 'สแกน QR Code';

  @override
  String get cameraPermission => 'สิทธิ์การใช้กล้อง';

  @override
  String get cameraPermissionDescription =>
      'เพื่อให้สามารถสแกน QR Code ได้ แอปต้องการสิทธิ์ในการเข้าถึงกล้องของคุณ โปรดอนุญาตสิทธิ์กล้องในการตั้งค่า';

  @override
  String get cameraPermissionDenied => 'ไม่ได้รับอนุญาตให้ใช้กล้อง';

  @override
  String get positionQRCodeInFrame => 'วาง QR Code ในกรอบเพื่อสแกน';

  @override
  String get qrCodeScannedSuccessfully => 'สแกน QR Code สำเร็จ';

  @override
  String get stopScanning => 'หยุดการสแกน';

  @override
  String get startScanning => 'เริ่มการสแกน';

  @override
  String get locationPermissionRequired => 'ต้องการสิทธิ์ตำแหน่ง';

  @override
  String get locationPermissionDescription =>
      'เพื่อให้สามารถตรวจสอบตำแหน่งของคุณสำหรับภารกิจนี้ แอปต้องการสิทธิ์ในการเข้าถึงตำแหน่งของคุณ โปรดอนุญาตสิทธิ์ตำแหน่งในการตั้งค่า';

  @override
  String get locationPermissionDenied => 'ไม่ได้รับอนุญาตให้ใช้ตำแหน่ง';

  @override
  String get grantPermission => 'อนุญาตสิทธิ์';

  @override
  String get grantLocationPermission => 'อนุญาตสิทธิ์ตำแหน่ง';

  @override
  String get missionCompleted => 'ภารกิจสำเร็จ';

  @override
  String get answerQuestion => 'ตอบคำถาม';

  @override
  String get noCampaignsAvailable => 'ยังไม่มีแคมเปญในขณะนี้';

  @override
  String get forgotPasswordTitle => 'รีเซ็ตรหัสผ่าน';

  @override
  String get forgotPasswordDescription =>
      'กรอกที่อยู่อีเมลของคุณด้านล่างและเราจะส่งคำแนะนำในการรีเซ็ตรหัสผ่านให้คุณ';

  @override
  String get sendResetLink => 'ส่งลิงก์รีเซ็ต';

  @override
  String get sendResetLinkSuccess =>
      'หากมีบัญชีที่ใช้อีเมลดังกล่าวอยู่ ลิงก์สำหรับรีเซ็ตรหัสผ่านจะถูกส่งไปแล้ว';

  @override
  String get backToLogin => 'กลับไปที่การเข้าสู่ระบบ';

  @override
  String get upcoming => 'เร็วๆ นี้';

  @override
  String get inProgress => 'กำลังดำเนินการ';

  @override
  String get expired => 'สิ้นสุดแล้ว';

  @override
  String get totalWalkWingCoins => 'เหรียญ WalkWing สะสม';

  @override
  String get totalCarbonCoins => 'เหรียญ Carbon สะสม';

  @override
  String get todayCaloriesBurned => 'เผาผลาญแคลอรี่วันนี้';

  @override
  String get todayCarbonReduction => 'ลดคาร์บอนวันนี้';
}
