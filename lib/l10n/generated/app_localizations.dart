import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_th.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('th'),
    Locale('zh')
  ];

  /// Default name used when no user is logged in.
  ///
  /// In en, this message translates to:
  /// **'John Doe'**
  String get annoymousName;

  /// Text shown in the AppBar of the Counter Page
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get counterAppBarTitle;

  /// Greet the user by their name.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}!'**
  String greeting(String name);

  /// Text for the login button.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Welcome message text
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get welcomeTo;

  /// App name
  ///
  /// In en, this message translates to:
  /// **'WalkWing'**
  String get walkwing;

  /// Login with Line button text
  ///
  /// In en, this message translates to:
  /// **'Continue with Line'**
  String get continueWithLine;

  /// Login with Google button text
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Login with Apple button text
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// Sign up button text
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// Error message when login fails
  ///
  /// In en, this message translates to:
  /// **'Failed to Login'**
  String get failedToLogin;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Email field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Password field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// Confirm password field label
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// Confirm password field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your password again'**
  String get enterYourPasswordAgain;

  /// Password mismatch validation error
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// Settings title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Change languages option
  ///
  /// In en, this message translates to:
  /// **'Change Languages'**
  String get changeLanguages;

  /// Notifications option
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Terms and conditions option
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// Cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Success label
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// Empty state text
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get empty;

  /// Badge label
  ///
  /// In en, this message translates to:
  /// **'Badge'**
  String get badge;

  /// Registration page title
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// Account step title
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// Personal step title
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// Review step title
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// Back button text
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Next button text
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Submit button text
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// Submitting button text
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get submitting;

  /// Username field label
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// Username field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your username'**
  String get enterYourUsername;

  /// First name field label
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// First name field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get enterYourFirstName;

  /// Last name field label
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// Last name field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your last name'**
  String get enterYourLastName;

  /// Phone number field label
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// Phone number field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhoneNumber;

  /// Country field label
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// Search country hint text
  ///
  /// In en, this message translates to:
  /// **'Search country'**
  String get searchCountry;

  /// Province field label
  ///
  /// In en, this message translates to:
  /// **'Province'**
  String get province;

  /// District field label
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// Subdistrict field label
  ///
  /// In en, this message translates to:
  /// **'Subdistrict'**
  String get subdistrict;

  /// Zip code field label
  ///
  /// In en, this message translates to:
  /// **'Zip Code'**
  String get zipCode;

  /// Address field label
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// Address field hint text
  ///
  /// In en, this message translates to:
  /// **'Enter your full address'**
  String get enterYourFullAddress;

  /// Gender field label
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// Gender field hint text
  ///
  /// In en, this message translates to:
  /// **'Select Gender'**
  String get selectGender;

  /// Birth date field label
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// Birth date validation error
  ///
  /// In en, this message translates to:
  /// **'Birth date must be in the past'**
  String get birthDateMustBeInThePast;

  /// Password validation error
  ///
  /// In en, this message translates to:
  /// **'Password must have digit, uppercase and lowercase. Great than 8 characters'**
  String get passwordMustHaveDigitUppercaseAndLowercase;

  /// Registration success message
  ///
  /// In en, this message translates to:
  /// **'Successfully registered'**
  String get successfullyRegistered;

  /// Registration success description
  ///
  /// In en, this message translates to:
  /// **'Continue to OTP verification'**
  String get continueToOtpVerification;

  /// Registration error message
  ///
  /// In en, this message translates to:
  /// **'Failed to Register'**
  String get failedToRegister;

  /// History page title
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// Date filter label
  ///
  /// In en, this message translates to:
  /// **'Filter by date'**
  String get filterByDate;

  /// Carbon points category
  ///
  /// In en, this message translates to:
  /// **'Carbon points'**
  String get carbonPoints;

  /// Received text for history items
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// Home navigation label
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Campaigns navigation label
  ///
  /// In en, this message translates to:
  /// **'Campaigns'**
  String get campaigns;

  /// Challenges navigation label
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get challenges;

  /// Gashapons navigation label
  ///
  /// In en, this message translates to:
  /// **'Gashapons'**
  String get gashapons;

  /// Shops navigation label
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get shops;

  /// Profile load error message
  ///
  /// In en, this message translates to:
  /// **'Failed to load profile data'**
  String get failedToLoadProfileData;

  /// Image capture error message
  ///
  /// In en, this message translates to:
  /// **'Failed to capture image'**
  String get failedToCaptureImage;

  /// Image selection error message
  ///
  /// In en, this message translates to:
  /// **'Failed to select image'**
  String get failedToSelectImage;

  /// Profile picture update success message
  ///
  /// In en, this message translates to:
  /// **'Profile picture updated successfully'**
  String get profilePictureUpdatedSuccessfully;

  /// Profile picture update error message
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile picture'**
  String get failedToUpdateProfilePicture;

  /// Profile picture upload error message
  ///
  /// In en, this message translates to:
  /// **'Failed to upload profile picture'**
  String get failedToUploadProfilePicture;

  /// Profile picture removal success message
  ///
  /// In en, this message translates to:
  /// **'Profile picture removed successfully'**
  String get profilePictureRemovedSuccessfully;

  /// Profile picture removal error message
  ///
  /// In en, this message translates to:
  /// **'Failed to remove profile picture'**
  String get failedToRemoveProfilePicture;

  /// Password change success message
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChangedSuccessfully;

  /// Password change error message
  ///
  /// In en, this message translates to:
  /// **'Failed to change password'**
  String get failedToChangePassword;

  /// Display badges update success message
  ///
  /// In en, this message translates to:
  /// **'Display badges updated successfully'**
  String get displayBadgesUpdatedSuccessfully;

  /// Display badges update error message
  ///
  /// In en, this message translates to:
  /// **'Failed to update display badges'**
  String get failedToUpdateDisplayBadges;

  /// Logout error message
  ///
  /// In en, this message translates to:
  /// **'Failed to logout'**
  String get failedToLogout;

  /// Form initialization error message
  ///
  /// In en, this message translates to:
  /// **'Form is not initialized properly'**
  String get formIsNotInitializedProperly;

  /// Validation error title
  ///
  /// In en, this message translates to:
  /// **'Validation Error'**
  String get validationError;

  /// Form validation error message
  ///
  /// In en, this message translates to:
  /// **'Please fix the errors in the form before saving'**
  String get pleaseFixTheErrorsInTheFormBeforeSaving;

  /// Address update success message
  ///
  /// In en, this message translates to:
  /// **'Address information updated successfully'**
  String get addressInformationUpdatedSuccessfully;

  /// Address update error message
  ///
  /// In en, this message translates to:
  /// **'Failed to update address information'**
  String get failedToUpdateAddressInformation;

  /// Generic unexpected error message
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get anUnexpectedErrorOccurred;

  /// Account update success message
  ///
  /// In en, this message translates to:
  /// **'Account information updated successfully'**
  String get accountInformationUpdatedSuccessfully;

  /// Account update error message
  ///
  /// In en, this message translates to:
  /// **'Failed to update account information'**
  String get failedToUpdateAccountInformation;

  /// Item redemption error message
  ///
  /// In en, this message translates to:
  /// **'Failed to request to redeem item'**
  String get failedToRequestToRedeemItem;

  /// Item shipping error message
  ///
  /// In en, this message translates to:
  /// **'Failed to request to ship item'**
  String get failedToRequestToShipItem;

  /// Notifications enabled success message
  ///
  /// In en, this message translates to:
  /// **'Notifications enabled successfully'**
  String get notificationsEnabledSuccessfully;

  /// Notifications disabled success message
  ///
  /// In en, this message translates to:
  /// **'Notifications disabled successfully'**
  String get notificationsDisabledSuccessfully;

  /// Language availability message
  ///
  /// In en, this message translates to:
  /// **'This language will be available soon'**
  String get thisLanguageWillBeAvailableSoon;

  /// Language change success message
  ///
  /// In en, this message translates to:
  /// **'Language changed successfully'**
  String get languageChangedSuccessfully;

  /// Language change error message
  ///
  /// In en, this message translates to:
  /// **'Failed to change language'**
  String get failedToChangeLanguage;

  /// Select tag modal title
  ///
  /// In en, this message translates to:
  /// **'Select Tag'**
  String get selectTag;

  /// Available tag selection label
  ///
  /// In en, this message translates to:
  /// **'Select Available Tag'**
  String get selectAvailableTag;

  /// Tag name placeholder
  ///
  /// In en, this message translates to:
  /// **'Tag Name'**
  String get tagName;

  /// Save button text
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Tag loading error message
  ///
  /// In en, this message translates to:
  /// **'Failed to load available tags'**
  String get failedToLoadAvailableTags;

  /// Tag selection validation message
  ///
  /// In en, this message translates to:
  /// **'Please select a tag'**
  String get pleaseSelectATag;

  /// Tag update success message
  ///
  /// In en, this message translates to:
  /// **'Tag updated successfully'**
  String get tagUpdatedSuccessfully;

  /// Tag update error message
  ///
  /// In en, this message translates to:
  /// **'Failed to update tag'**
  String get failedToUpdateTag;

  /// Required field asterisk marker
  ///
  /// In en, this message translates to:
  /// **' *'**
  String get requiredFieldMarker;

  /// Points claimed dialog title
  ///
  /// In en, this message translates to:
  /// **'Points Claimed!'**
  String get pointsClaimed;

  /// Congratulations message
  ///
  /// In en, this message translates to:
  /// **'Congratulations!!'**
  String get congratulations;

  /// Points received message
  ///
  /// In en, this message translates to:
  /// **'You\'ve received'**
  String get youveReceived;

  /// $WW Points label
  ///
  /// In en, this message translates to:
  /// **'\$WW Points'**
  String get wwPoints;

  /// Back to homepage button
  ///
  /// In en, this message translates to:
  /// **'Back to Homepage'**
  String get backToHomepage;

  /// Claim failed error message
  ///
  /// In en, this message translates to:
  /// **'Claim Failed'**
  String get claimFailed;

  /// Welcome message
  ///
  /// In en, this message translates to:
  /// **'Welcome {username}'**
  String welcomeUser(String username);

  /// OTP button text
  ///
  /// In en, this message translates to:
  /// **'OTP'**
  String get otp;

  /// Today's steps label
  ///
  /// In en, this message translates to:
  /// **'Today\'s Steps'**
  String get todaysSteps;

  /// Conversion message
  ///
  /// In en, this message translates to:
  /// **'Can be converted into'**
  String get canBeConvertedInto;

  /// Steps unit
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// Points claim question
  ///
  /// In en, this message translates to:
  /// **'Did you received your points today?'**
  String get didYouReceivedYourPointsToday;

  /// Claim points button
  ///
  /// In en, this message translates to:
  /// **'Claim your points'**
  String get claimYourPoints;

  /// Missed points message
  ///
  /// In en, this message translates to:
  /// **'Missed a day? Claim past points'**
  String get missedADayClaimPastPoints;

  /// Claim missed button
  ///
  /// In en, this message translates to:
  /// **'Claim Missed'**
  String get claimMissed;

  /// Carbon reduction label
  ///
  /// In en, this message translates to:
  /// **'Daily Carbon Reduction (g)'**
  String get dailyCarbonReduction;

  /// Calories burned label
  ///
  /// In en, this message translates to:
  /// **'Calories Burned Today (Cal)'**
  String get caloriesBurnedToday;

  /// Highlight challenges section
  ///
  /// In en, this message translates to:
  /// **'Highlight Challenges'**
  String get highlightChallenges;

  /// Challenge name placeholder
  ///
  /// In en, this message translates to:
  /// **'Challenge Name'**
  String get challengeName;

  /// Missed points dialog message
  ///
  /// In en, this message translates to:
  /// **'Don\'t miss out! Claim your points,\nfor the last 3 days.'**
  String get dontMissOutClaimYourPoints;

  /// Step walked label
  ///
  /// In en, this message translates to:
  /// **'Step Walked'**
  String get stepWalked;

  /// Claimed status
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get claimed;

  /// Will received message
  ///
  /// In en, this message translates to:
  /// **'Will received'**
  String get willReceived;

  /// $WW Point singular
  ///
  /// In en, this message translates to:
  /// **'\$WW Point'**
  String get wwPoint;

  /// Cannot convert message
  ///
  /// In en, this message translates to:
  /// **'Cannot convert to \$WW Point'**
  String get cannotConvertToWwPoint;

  /// Profile page title
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Profile page title
  ///
  /// In en, this message translates to:
  /// **'Join History'**
  String get joinHistory;

  /// Add badge text
  ///
  /// In en, this message translates to:
  /// **'Add Badge'**
  String get addBadge;

  /// Total steps label
  ///
  /// In en, this message translates to:
  /// **'Total Steps'**
  String get totalSteps;

  /// Account information section
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInformation;

  /// Name field label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Surname field label
  ///
  /// In en, this message translates to:
  /// **'Surname'**
  String get surname;

  /// Address information section
  ///
  /// In en, this message translates to:
  /// **'Address Information'**
  String get addressInformation;

  /// Address line 1 label
  ///
  /// In en, this message translates to:
  /// **'Address Line 1'**
  String get addressLine1;

  /// Address line 2 label
  ///
  /// In en, this message translates to:
  /// **'Address Line 2'**
  String get addressLine2;

  /// City field label
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// State/Province field label
  ///
  /// In en, this message translates to:
  /// **'State / Province'**
  String get stateProvince;

  /// Zip/Postal code field label
  ///
  /// In en, this message translates to:
  /// **'Zip / Postal Code'**
  String get zipPostalCode;

  /// Logout button text
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Logout confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmation;

  /// Download catalog button label
  ///
  /// In en, this message translates to:
  /// **'Download Catalog'**
  String get downloadCatalog;

  /// Shop page title
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// Shop search placeholder
  ///
  /// In en, this message translates to:
  /// **'What\'s you looking for?'**
  String get whatAreYouLookingFor;

  /// Error message
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// Retry button text
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No shops available message
  ///
  /// In en, this message translates to:
  /// **'No filteredShops available'**
  String get noFilteredShopsAvailable;

  /// Claim button text
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claim;

  /// Get coins button text
  ///
  /// In en, this message translates to:
  /// **'Get Coins'**
  String get getCoins;

  /// Intro page title
  ///
  /// In en, this message translates to:
  /// **'Intro'**
  String get intro;

  /// Video placeholder text
  ///
  /// In en, this message translates to:
  /// **'video'**
  String get video;

  /// Continue button text
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// Coming soon text
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// Carbon points with symbol
  ///
  /// In en, this message translates to:
  /// **'Carbon Points (\$CC)'**
  String get carbonPointsWithSymbol;

  /// Notifications enabled status
  ///
  /// In en, this message translates to:
  /// **'Notifications are currently enabled'**
  String get notificationsEnabled;

  /// Notifications disabled status
  ///
  /// In en, this message translates to:
  /// **'Notifications are currently disabled'**
  String get notificationsDisabled;

  /// Enable button text
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// Disable button text
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disable;

  /// Notifications enabled success message
  ///
  /// In en, this message translates to:
  /// **'Notifications enabled successfully'**
  String get notificationsEnabledSuccess;

  /// Notifications disabled success message
  ///
  /// In en, this message translates to:
  /// **'Notifications disabled successfully'**
  String get notificationsDisabledSuccess;

  /// Failed to update notification settings error message
  ///
  /// In en, this message translates to:
  /// **'Failed to update notification settings'**
  String get failedToUpdateNotificationSettings;

  /// Delete account option
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// Delete account dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccountTitle;

  /// Delete account warning message
  ///
  /// In en, this message translates to:
  /// **'Warning: This action cannot be reversed. All your data will be permanently deleted.'**
  String get deleteAccountWarning;

  /// Delete account button text
  ///
  /// In en, this message translates to:
  /// **'Delete Account now'**
  String get deleteAccountNow;

  /// Delete account error message
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account'**
  String get failedToDeleteAccount;

  /// Confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// Delete account confirmation message
  ///
  /// In en, this message translates to:
  /// **'Your account will be lost and cannot be recovered!'**
  String get deleteAccountConfirmation;

  /// Yes button text
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No button text
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Contact text
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// Title for the social media section
  ///
  /// In en, this message translates to:
  /// **'Social media'**
  String get socialMedia;

  /// Label for displaying a URL
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get url;

  /// Snackbar message when copy succeeds
  ///
  /// In en, this message translates to:
  /// **'Success copy'**
  String get copySuccess;

  /// Close button text
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No data available message
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// Welcome text
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// To text
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// Fallback intro text
  ///
  /// In en, this message translates to:
  /// **'Welcome to WalkWing'**
  String get welcomeToWalkwing;

  /// Error message when introductions fail to load
  ///
  /// In en, this message translates to:
  /// **'Error loading introductions: {error}'**
  String errorLoadingIntroductions(String error);

  /// Health permission required title
  ///
  /// In en, this message translates to:
  /// **'Health permission required'**
  String get healthPermissionRequired;

  /// Health permission required description
  ///
  /// In en, this message translates to:
  /// **'To allow the app to track your steps and provide the best experience, we need permission to access your health data. Please grant health permission in the settings.'**
  String get healthPermissionDescription;

  /// Enable health permission button text
  ///
  /// In en, this message translates to:
  /// **'Enable Health Permission'**
  String get enableHealthPermission;

  /// Instructions to enable health permission
  ///
  /// In en, this message translates to:
  /// **'Go to Settings > Apps > WalkWing > Enable Health Permission'**
  String get enableHealthInstructions;

  /// Open health settings button text
  ///
  /// In en, this message translates to:
  /// **'Go to Health Settings'**
  String get openHealthSettings;

  /// Health Connect page title
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get healthConnect;

  /// Device not supported message
  ///
  /// In en, this message translates to:
  /// **'Device Not Supported'**
  String get deviceNotSupported;

  /// Device not supported description
  ///
  /// In en, this message translates to:
  /// **'Your device does not support Health Connect, which is required for step tracking in the WalkWing app.'**
  String get deviceNotSupportedDescription;

  /// Health Connect installation required message
  ///
  /// In en, this message translates to:
  /// **'Health Connect installation required'**
  String get healthConnectInstallRequired;

  /// Health Connect installation description
  ///
  /// In en, this message translates to:
  /// **'The WalkWing app requires Health Connect as an intermediary to read step data from health apps on your device, such as Google Fit or Samsung Health.'**
  String get healthConnectInstallDescription;

  /// Health Connect installation step 1
  ///
  /// In en, this message translates to:
  /// **'Make sure you have a health app like Google Fit or Samsung Health installed on your device'**
  String get healthConnectInstallStep1;

  /// Health Connect installation step 2
  ///
  /// In en, this message translates to:
  /// **'Press the \"Install Health Connect\" button below or go to the Google Play Store to download and install the app'**
  String get healthConnectInstallStep2;

  /// Health Connect installation step 3
  ///
  /// In en, this message translates to:
  /// **'Open the Health Connect app and grant WalkWing access to step data'**
  String get healthConnectInstallStep3;

  /// Health Connect installation step 4
  ///
  /// In en, this message translates to:
  /// **'Return to the WalkWing app'**
  String get healthConnectInstallStep4;

  /// Install Health Connect button text
  ///
  /// In en, this message translates to:
  /// **'Install Health Connect'**
  String get installHealthConnect;

  /// Already installed try again button text
  ///
  /// In en, this message translates to:
  /// **'I have installed it, try again'**
  String get alreadyInstalledTryAgain;

  /// Android health permission required title
  ///
  /// In en, this message translates to:
  /// **'Android health permission required'**
  String get androidHealthPermissionRequired;

  /// Android health permission required description
  ///
  /// In en, this message translates to:
  /// **'Even if you have Google Fit, the app must be granted permission through Health Connect before it can read data.'**
  String get androidHealthPermissionDescription;

  /// Android health permission step 1
  ///
  /// In en, this message translates to:
  /// **'Open the Health Connect app'**
  String get androidHealthPermissionStep1;

  /// Android health permission step 2
  ///
  /// In en, this message translates to:
  /// **'Go to App permissions'**
  String get androidHealthPermissionStep2;

  /// Android health permission step 3
  ///
  /// In en, this message translates to:
  /// **'Select Walkwing'**
  String get androidHealthPermissionStep3;

  /// Android health permission step 4
  ///
  /// In en, this message translates to:
  /// **'Enable Steps permission'**
  String get androidHealthPermissionStep4;

  /// iOS health permission required title
  ///
  /// In en, this message translates to:
  /// **'iOS health permission required'**
  String get iosHealthPermissionRequired;

  /// iOS health permission required description
  ///
  /// In en, this message translates to:
  /// **'The app must be authorized by Apple Health'**
  String get iosHealthPermissionDescription;

  /// iOS health permission step 1
  ///
  /// In en, this message translates to:
  /// **'Open the Health app'**
  String get iosHealthPermissionStep1;

  /// iOS health permission step 2
  ///
  /// In en, this message translates to:
  /// **'Go to Profile > Apps'**
  String get iosHealthPermissionStep2;

  /// iOS health permission step 3
  ///
  /// In en, this message translates to:
  /// **'Select Walkwing'**
  String get iosHealthPermissionStep3;

  /// iOS health permission step 4
  ///
  /// In en, this message translates to:
  /// **'Enable Steps permission'**
  String get iosHealthPermissionStep4;

  /// Request permission button text
  ///
  /// In en, this message translates to:
  /// **'Request permission'**
  String get requestPermission;

  /// Open settings button text
  ///
  /// In en, this message translates to:
  /// **'Go to settings'**
  String get openSettings;

  /// Health Connect setup success message
  ///
  /// In en, this message translates to:
  /// **'Connection successful!'**
  String get healthConnectSetupSuccess;

  /// Health Connect setup success description
  ///
  /// In en, this message translates to:
  /// **'The WalkWing app can now read your step data. Enjoy walking and earning rewards!'**
  String get healthConnectSetupSuccessDescription;

  /// Get started button text
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// Generic error occurred message
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccur;

  /// Unknown error message
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred, please try again'**
  String get unknownError;

  /// Forgot password link text
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// Register text
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// Create Account button text
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// Text between divider for login
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// Text between divider for register
  ///
  /// In en, this message translates to:
  /// **'Or register with'**
  String get orRegisterWith;

  /// Google sign in button
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// Google sign up button
  ///
  /// In en, this message translates to:
  /// **'Sign up with Google'**
  String get signUpWithGoogle;

  /// Apple sign in button
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get signInWithApple;

  /// Apple sign up button
  ///
  /// In en, this message translates to:
  /// **'Sign up with Apple'**
  String get signUpWithApple;

  /// Hint for username registration
  ///
  /// In en, this message translates to:
  /// **'Choose a username'**
  String get chooseAUsername;

  /// Hint for password registration
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createAPassword;

  /// Hint for confirm password
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get confirmYourPassword;

  /// Success message after registration
  ///
  /// In en, this message translates to:
  /// **'Registration successful. Please login.'**
  String get registrationSuccessfulPleaseLogin;

  /// Validation error for terms
  ///
  /// In en, this message translates to:
  /// **'You must accept terms to continue'**
  String get youMustAcceptTermsToContinue;

  /// Password validation error
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters and contain at least one lowercase letter, one uppercase letter, and one number'**
  String get passwordValidationError;

  /// Password strength weak
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get weak;

  /// Password strength fair
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get fair;

  /// Password strength strong
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get strong;

  /// Steps to goal text
  ///
  /// In en, this message translates to:
  /// **'steps to goal'**
  String get stepsToGoal;

  /// Available to claim label
  ///
  /// In en, this message translates to:
  /// **'Available to Claim'**
  String get availableToClaim;

  /// Generic coins label
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get coins;

  /// WW coins label
  ///
  /// In en, this message translates to:
  /// **'WW Coins'**
  String get wwCoins;

  /// CC coins label
  ///
  /// In en, this message translates to:
  /// **'CC Coins'**
  String get ccCoins;

  /// Calories label
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get caloriesLabel;

  /// CO2e emissions label
  ///
  /// In en, this message translates to:
  /// **'CO2e'**
  String get co2eLabel;

  /// Campaign highlights section title
  ///
  /// In en, this message translates to:
  /// **'Campaign Highlights'**
  String get campaignsHighlights;

  /// See all link text
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// Challenge highlights section title
  ///
  /// In en, this message translates to:
  /// **'Challenge Highlights'**
  String get challengesHighlights;

  /// Join now button text
  ///
  /// In en, this message translates to:
  /// **'Join now'**
  String get joinNow;

  /// Banner title for exploring Thailand
  ///
  /// In en, this message translates to:
  /// **'Explore Thailand!'**
  String get exploreThailand;

  /// Banner subtitle
  ///
  /// In en, this message translates to:
  /// **'Discover amazing destinations'**
  String get discoverAmazingDestinations;

  /// Label for mission activity type
  ///
  /// In en, this message translates to:
  /// **'Mission'**
  String get mission;

  /// Label for trip activity type
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get trip;

  /// Coin history tab label
  ///
  /// In en, this message translates to:
  /// **'Coin History'**
  String get coinHistory;

  /// Collection bag menu option
  ///
  /// In en, this message translates to:
  /// **'Collection Bag'**
  String get collectionBag;

  /// Stats history tab label
  ///
  /// In en, this message translates to:
  /// **'Stats History'**
  String get statsHistory;

  /// Page title for coin and stats history
  ///
  /// In en, this message translates to:
  /// **'Coin History & Stats'**
  String get coinAndStatsHistory;

  /// Transaction title for mint step
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get transactionMintStep;

  /// Transaction title for gashapon purchase
  ///
  /// In en, this message translates to:
  /// **'Gashapon'**
  String get transactionGashapon;

  /// Transaction title for shop purchase
  ///
  /// In en, this message translates to:
  /// **'Shop Purchase'**
  String get transactionShop;

  /// Transaction title for campaign reward
  ///
  /// In en, this message translates to:
  /// **'Campaign'**
  String get transactionCampaign;

  /// Transaction title for mission reward
  ///
  /// In en, this message translates to:
  /// **'Mission'**
  String get transactionMission;

  /// Default transaction title
  ///
  /// In en, this message translates to:
  /// **'Coin Transaction'**
  String get transactionCoinList;

  /// Subtitle for walking transactions
  ///
  /// In en, this message translates to:
  /// **'From walking'**
  String get transactionSubtitleStep;

  /// Generic success subtitle
  ///
  /// In en, this message translates to:
  /// **'Transaction successful'**
  String get transactionSubtitleSuccess;

  /// Header for unclaimed items section
  ///
  /// In en, this message translates to:
  /// **'Unclaimed Items'**
  String get unclaimedItems;

  /// Suffix for days ago
  ///
  /// In en, this message translates to:
  /// **'days ago'**
  String get daysAgo;

  /// Explanation for claiming past items
  ///
  /// In en, this message translates to:
  /// **'Claim back at 50% rate'**
  String get claimBackRate;

  /// Empty state for transaction history
  ///
  /// In en, this message translates to:
  /// **'No transaction history found'**
  String get noTransactionHistory;

  /// Message when all past points have been claimed
  ///
  /// In en, this message translates to:
  /// **'All points claimed! No past items to claim.'**
  String get allPointsClaimed;

  /// Reduce Carbon stat type
  ///
  /// In en, this message translates to:
  /// **'Reduce Carbon'**
  String get reduceCarbon;

  /// Burn Calories stat type
  ///
  /// In en, this message translates to:
  /// **'Burn Calories'**
  String get burnCalories;

  /// Week time period
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// Month time period
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// Empty state text when no data is available
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get noData;

  /// Account settings section header
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// Language setting label
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Language setting description
  ///
  /// In en, this message translates to:
  /// **'Select the language you prefer'**
  String get selectLanguageYouPrefer;

  /// Push notifications setting label
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// Push notifications description
  ///
  /// In en, this message translates to:
  /// **'Receive notifications about activities'**
  String get receiveNotificationsAboutActivities;

  /// Privacy and security section header
  ///
  /// In en, this message translates to:
  /// **'Privacy and Security'**
  String get privacyAndSecurity;

  /// Location tracking setting label
  ///
  /// In en, this message translates to:
  /// **'Location Tracking'**
  String get locationTracking;

  /// Location tracking description
  ///
  /// In en, this message translates to:
  /// **'Allow access to your location for activities'**
  String get allowAccessToYourLocationForActivities;

  /// Terms and conditions setting label
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditionsPolicy;

  /// Terms and conditions description
  ///
  /// In en, this message translates to:
  /// **'Privacy policy and terms of use'**
  String get privacyPolicyAndTermsOfUse;

  /// Terms of service label
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// Privacy policy label
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Prefix text for terms agreement checkbox
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get iAgreeToThe;

  /// Conjunction and
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get andText;

  /// Help and support section header
  ///
  /// In en, this message translates to:
  /// **'Help and Support'**
  String get helpAndSupport;

  /// Contact support setting label
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// Recommend app setting label
  ///
  /// In en, this message translates to:
  /// **'Recommend App'**
  String get recommendApp;

  /// Danger zone section header
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// Delete account description
  ///
  /// In en, this message translates to:
  /// **'Delete account and all data permanently'**
  String get deleteAccountAndAllDataPermanently;

  /// Shop search placeholder
  ///
  /// In en, this message translates to:
  /// **'Search by shop name...'**
  String get searchByShopName;

  /// Location selector placeholder
  ///
  /// In en, this message translates to:
  /// **'Select location'**
  String get selectLocation;

  /// Shop promo banner title
  ///
  /// In en, this message translates to:
  /// **'Shop with Us!'**
  String get shopWithUs;

  /// Shop promo banner subtitle
  ///
  /// In en, this message translates to:
  /// **'Special discounts for members'**
  String get specialDiscountsForMembers;

  /// Empty state for shop items
  ///
  /// In en, this message translates to:
  /// **'No items available'**
  String get noItemsAvailable;

  /// Stock count label
  ///
  /// In en, this message translates to:
  /// **'Stock: {count}'**
  String stockCount(int count);

  /// Buy button text
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// Purchase confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Confirm Purchase'**
  String get confirmPurchase;

  /// WW price label
  ///
  /// In en, this message translates to:
  /// **'WW Price'**
  String get wwPrice;

  /// CC price label
  ///
  /// In en, this message translates to:
  /// **'CC Price'**
  String get ccPrice;

  /// Current balance label
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get currentBalance;

  /// Balance after purchase label
  ///
  /// In en, this message translates to:
  /// **'Balance After\nPurchase'**
  String get balanceAfterPurchase;

  /// Carbon balance after purchase label
  ///
  /// In en, this message translates to:
  /// **'Balance Carbon After\nPurchase'**
  String get balanceCarbonAfterPurchase;

  /// Confirm button text
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// Insufficient balance error message
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get insufficientBalance;

  /// Purchase success dialog title
  ///
  /// In en, this message translates to:
  /// **'Purchase Successful'**
  String get purchaseSuccessful;

  /// Purchase complete message
  ///
  /// In en, this message translates to:
  /// **'Purchase Complete!'**
  String get purchaseComplete;

  /// Item added success message
  ///
  /// In en, this message translates to:
  /// **'Your item has been added successfully'**
  String get itemAddedSuccessfully;

  /// Done button text
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Free price label
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get free;

  /// Purchase error message
  ///
  /// In en, this message translates to:
  /// **'Failed to purchase item: {error}'**
  String failedToPurchaseItem(String error);

  /// No description provided for @backpack.
  ///
  /// In en, this message translates to:
  /// **'Backpack'**
  String get backpack;

  /// No description provided for @backpackShopItems.
  ///
  /// In en, this message translates to:
  /// **'Shop Items'**
  String get backpackShopItems;

  /// No description provided for @backpackGashaponRewards.
  ///
  /// In en, this message translates to:
  /// **'Gashapon Rewards'**
  String get backpackGashaponRewards;

  /// No description provided for @backpackSearchHint.
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get backpackSearchHint;

  /// No description provided for @backpackHowItWorks.
  ///
  /// In en, this message translates to:
  /// **'How does this work?'**
  String get backpackHowItWorks;

  /// No description provided for @backpackRedeemMethod.
  ///
  /// In en, this message translates to:
  /// **'Redeem Method'**
  String get backpackRedeemMethod;

  /// No description provided for @backpackShippingStatus.
  ///
  /// In en, this message translates to:
  /// **'Shipping Status'**
  String get backpackShippingStatus;

  /// No description provided for @backpackFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get backpackFilterAll;

  /// No description provided for @backpackShopTab.
  ///
  /// In en, this message translates to:
  /// **'Shop Items'**
  String get backpackShopTab;

  /// No description provided for @backpackGashaponTab.
  ///
  /// In en, this message translates to:
  /// **'Gashapon'**
  String get backpackGashaponTab;

  /// No description provided for @backpackErrorLoadingItems.
  ///
  /// In en, this message translates to:
  /// **'Error loading items'**
  String get backpackErrorLoadingItems;

  /// No description provided for @backpackErrorLoadingRewards.
  ///
  /// In en, this message translates to:
  /// **'Error loading rewards'**
  String get backpackErrorLoadingRewards;

  /// No description provided for @backpackRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get backpackRetry;

  /// No description provided for @backpackNoItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get backpackNoItemsFound;

  /// No description provided for @backpackNoRewardsFound.
  ///
  /// In en, this message translates to:
  /// **'No rewards found'**
  String get backpackNoRewardsFound;

  /// No description provided for @backpackStatusRedeemed.
  ///
  /// In en, this message translates to:
  /// **'Redeemed'**
  String get backpackStatusRedeemed;

  /// No description provided for @backpackStatusReadyToRedeem.
  ///
  /// In en, this message translates to:
  /// **'Ready to Redeem'**
  String get backpackStatusReadyToRedeem;

  /// No description provided for @backpackDeliveryShipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get backpackDeliveryShipping;

  /// No description provided for @backpackDeliveryPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup at location'**
  String get backpackDeliveryPickup;

  /// No description provided for @backpackPurchasedAt.
  ///
  /// In en, this message translates to:
  /// **'Purchased: {date}'**
  String backpackPurchasedAt(String date);

  /// No description provided for @backpackPickupLocation.
  ///
  /// In en, this message translates to:
  /// **'Pickup: {location}'**
  String backpackPickupLocation(String location);

  /// No description provided for @backpackRedeemedAt.
  ///
  /// In en, this message translates to:
  /// **'Redeemed at {date}'**
  String backpackRedeemedAt(String date);

  /// No description provided for @backpackRedeemedLabel.
  ///
  /// In en, this message translates to:
  /// **'Redeemed'**
  String get backpackRedeemedLabel;

  /// No description provided for @backpackTrackingNo.
  ///
  /// In en, this message translates to:
  /// **'Tracking No. {trackingNumber}'**
  String backpackTrackingNo(String trackingNumber);

  /// No description provided for @backpackEnterAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter shipping address'**
  String get backpackEnterAddress;

  /// No description provided for @backpackRequestToShip.
  ///
  /// In en, this message translates to:
  /// **'Request to ship reward'**
  String get backpackRequestToShip;

  /// No description provided for @backpackSelfRedeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem by yourself'**
  String get backpackSelfRedeem;

  /// No description provided for @backpackShowQrCode.
  ///
  /// In en, this message translates to:
  /// **'Show QR Code to redeem'**
  String get backpackShowQrCode;

  /// No description provided for @backpackRedeemCode.
  ///
  /// In en, this message translates to:
  /// **'Redeem Code'**
  String get backpackRedeemCode;

  /// No description provided for @backpackEnterAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter address'**
  String get backpackEnterAddressTitle;

  /// No description provided for @backpackEnterAddressContent.
  ///
  /// In en, this message translates to:
  /// **'Please enter your shipping address before requesting to ship the reward'**
  String get backpackEnterAddressContent;

  /// No description provided for @backpackEnterAddressButton.
  ///
  /// In en, this message translates to:
  /// **'Enter Address'**
  String get backpackEnterAddressButton;

  /// No description provided for @backpackCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get backpackCancel;

  /// No description provided for @backpackConfirmShipping.
  ///
  /// In en, this message translates to:
  /// **'Confirm Shipping'**
  String get backpackConfirmShipping;

  /// No description provided for @backpackConfirmShippingContent.
  ///
  /// In en, this message translates to:
  /// **'Do you want to request shipping for this reward?'**
  String get backpackConfirmShippingContent;

  /// No description provided for @backpackConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get backpackConfirm;

  /// No description provided for @backpackShippingSuccess.
  ///
  /// In en, this message translates to:
  /// **'Shipping request successful'**
  String get backpackShippingSuccess;

  /// No description provided for @backpackConfirmRedeem.
  ///
  /// In en, this message translates to:
  /// **'Confirm Redemption'**
  String get backpackConfirmRedeem;

  /// No description provided for @backpackRedeemConditionWarning.
  ///
  /// In en, this message translates to:
  /// **'Please read the redemption conditions before proceeding.'**
  String get backpackRedeemConditionWarning;

  /// No description provided for @backpackBackToList.
  ///
  /// In en, this message translates to:
  /// **'Back to list'**
  String get backpackBackToList;

  /// No description provided for @backpackUnknownLocation.
  ///
  /// In en, this message translates to:
  /// **'Unknown location'**
  String get backpackUnknownLocation;

  /// No description provided for @backpackShowQrCodeInstruction.
  ///
  /// In en, this message translates to:
  /// **'Show this QR code to staff to redeem your reward at'**
  String get backpackShowQrCodeInstruction;

  /// No description provided for @backpackClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get backpackClose;

  /// No description provided for @backpackFailedToGenerateQr.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate QR code'**
  String get backpackFailedToGenerateQr;

  /// No description provided for @backpackNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get backpackNotAvailable;

  /// No description provided for @shippingStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for request to ship'**
  String get shippingStatusWaiting;

  /// No description provided for @shippingStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'Shipping In Progress'**
  String get shippingStatusInProgress;

  /// No description provided for @shippingStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Shipping Completed'**
  String get shippingStatusCompleted;

  /// No description provided for @shippingStatusRequested.
  ///
  /// In en, this message translates to:
  /// **'Shipping Requested'**
  String get shippingStatusRequested;

  /// No description provided for @redeemMethodSelf.
  ///
  /// In en, this message translates to:
  /// **'Redeem by yourself'**
  String get redeemMethodSelf;

  /// No description provided for @redeemMethodStaff.
  ///
  /// In en, this message translates to:
  /// **'Redeem by staff'**
  String get redeemMethodStaff;

  /// No description provided for @redeemMethodShippable.
  ///
  /// In en, this message translates to:
  /// **'Shippable Items'**
  String get redeemMethodShippable;

  /// No description provided for @redeemMethodUnredeemable.
  ///
  /// In en, this message translates to:
  /// **'Unredeemable'**
  String get redeemMethodUnredeemable;

  /// No description provided for @saveFile.
  ///
  /// In en, this message translates to:
  /// **'Save File'**
  String get saveFile;

  /// No description provided for @fileSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'File saved to Downloads'**
  String get fileSavedSuccessfully;

  /// No description provided for @failedToSaveFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to save file'**
  String get failedToSaveFile;

  /// No description provided for @challengeNotFound.
  ///
  /// In en, this message translates to:
  /// **'No challenge found. Please check back later.'**
  String get challengeNotFound;

  /// No description provided for @highlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get highlights;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @missionWalk.
  ///
  /// In en, this message translates to:
  /// **'Mission'**
  String get missionWalk;

  /// No description provided for @tripWalk.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get tripWalk;

  /// No description provided for @cityWalk.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityWalk;

  /// No description provided for @registrationDate.
  ///
  /// In en, this message translates to:
  /// **'Registration Date'**
  String get registrationDate;

  /// No description provided for @campaignDate.
  ///
  /// In en, this message translates to:
  /// **'Campaign Start Date'**
  String get campaignDate;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @participants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participants;

  /// No description provided for @rewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// No description provided for @aboutThisCampaign.
  ///
  /// In en, this message translates to:
  /// **'About This Campaign'**
  String get aboutThisCampaign;

  /// No description provided for @walkingRoute.
  ///
  /// In en, this message translates to:
  /// **'Walking Route'**
  String get walkingRoute;

  /// No description provided for @followThisPathForBestExperience.
  ///
  /// In en, this message translates to:
  /// **'Follow this path for the best experience'**
  String get followThisPathForBestExperience;

  /// No description provided for @completeMissionAlongTheRouteToEarnRewards.
  ///
  /// In en, this message translates to:
  /// **'Complete missions along the route to earn rewards'**
  String get completeMissionAlongTheRouteToEarnRewards;

  /// No description provided for @stops.
  ///
  /// In en, this message translates to:
  /// **'Stops'**
  String get stops;

  /// No description provided for @missions.
  ///
  /// In en, this message translates to:
  /// **'Missions'**
  String get missions;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// Number of rolls
  ///
  /// In en, this message translates to:
  /// **'{count} rolls'**
  String rollAmount(int count);

  /// No description provided for @organizedBy.
  ///
  /// In en, this message translates to:
  /// **'Organized by'**
  String get organizedBy;

  /// No description provided for @startingFrom.
  ///
  /// In en, this message translates to:
  /// **'Starting from'**
  String get startingFrom;

  /// No description provided for @registerDisabledBefore.
  ///
  /// In en, this message translates to:
  /// **'Registration not open yet'**
  String get registerDisabledBefore;

  /// No description provided for @registerEnabled.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerEnabled;

  /// No description provided for @buyTicket.
  ///
  /// In en, this message translates to:
  /// **'Buy ticket'**
  String get buyTicket;

  /// No description provided for @registerExpired.
  ///
  /// In en, this message translates to:
  /// **'Registration closed'**
  String get registerExpired;

  /// No description provided for @joinedDisabledBefore.
  ///
  /// In en, this message translates to:
  /// **'Campaign not started yet'**
  String get joinedDisabledBefore;

  /// No description provided for @joinedEnabled.
  ///
  /// In en, this message translates to:
  /// **'Join Campaign'**
  String get joinedEnabled;

  /// No description provided for @joinedExpired.
  ///
  /// In en, this message translates to:
  /// **'Campaign ended'**
  String get joinedExpired;

  /// No description provided for @campaignStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Campaign starts on {date}'**
  String campaignStartsOn(String date);

  /// No description provided for @registrationOpensOn.
  ///
  /// In en, this message translates to:
  /// **'Registration opens on {date}'**
  String registrationOpensOn(String date);

  /// No description provided for @missionsCompleted.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} missions completed'**
  String missionsCompleted(int completed, int total);

  /// No description provided for @claimMyRewards.
  ///
  /// In en, this message translates to:
  /// **'Claim My Rewards'**
  String get claimMyRewards;

  /// No description provided for @viewMyRewards.
  ///
  /// In en, this message translates to:
  /// **'View My Rewards'**
  String get viewMyRewards;

  /// No description provided for @completedAllMissions.
  ///
  /// In en, this message translates to:
  /// **'You have completed all missions'**
  String get completedAllMissions;

  /// No description provided for @rolls.
  ///
  /// In en, this message translates to:
  /// **'Rolls'**
  String get rolls;

  /// No description provided for @remainingRolls.
  ///
  /// In en, this message translates to:
  /// **'Remaining rolls: {count}'**
  String remainingRolls(int count);

  /// No description provided for @gashaponMachineTickets.
  ///
  /// In en, this message translates to:
  /// **'Gashapon Machine Tickets'**
  String get gashaponMachineTickets;

  /// No description provided for @goToGashapons.
  ///
  /// In en, this message translates to:
  /// **'Go to Gashapons'**
  String get goToGashapons;

  /// No description provided for @noMissionsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No missions available at the moment'**
  String get noMissionsAvailable;

  /// No description provided for @missionOf.
  ///
  /// In en, this message translates to:
  /// **'Mission {number} of {total}'**
  String missionOf(int number, int total);

  /// No description provided for @swipeToBrowseMissions.
  ///
  /// In en, this message translates to:
  /// **'Swipe to browse next/previous missions'**
  String get swipeToBrowseMissions;

  /// No description provided for @missionTypeScanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get missionTypeScanQr;

  /// No description provided for @missionTypeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get missionTypeQuestion;

  /// No description provided for @missionRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get missionRequiredLabel;

  /// No description provided for @missionCompletedLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get missionCompletedLabel;

  /// No description provided for @typeYourAnswerHere.
  ///
  /// In en, this message translates to:
  /// **'Type your answer here...'**
  String get typeYourAnswerHere;

  /// No description provided for @unknownLocation.
  ///
  /// In en, this message translates to:
  /// **'Unknown location'**
  String get unknownLocation;

  /// No description provided for @questionMission.
  ///
  /// In en, this message translates to:
  /// **'Question mission'**
  String get questionMission;

  /// No description provided for @yourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get yourAnswer;

  /// No description provided for @submitAnswer.
  ///
  /// In en, this message translates to:
  /// **'Submit answer'**
  String get submitAnswer;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQrCode;

  /// No description provided for @cameraPermission.
  ///
  /// In en, this message translates to:
  /// **'Camera Permission'**
  String get cameraPermission;

  /// No description provided for @cameraPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'To scan QR Codes, the app needs access to your camera. Please grant camera permission in settings.'**
  String get cameraPermissionDescription;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access denied'**
  String get cameraPermissionDenied;

  /// No description provided for @positionQRCodeInFrame.
  ///
  /// In en, this message translates to:
  /// **'Position the QR Code within the frame to scan'**
  String get positionQRCodeInFrame;

  /// No description provided for @qrCodeScannedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'QR Code scanned successfully'**
  String get qrCodeScannedSuccessfully;

  /// No description provided for @stopScanning.
  ///
  /// In en, this message translates to:
  /// **'Stop scanning'**
  String get stopScanning;

  /// No description provided for @startScanning.
  ///
  /// In en, this message translates to:
  /// **'Start scanning'**
  String get startScanning;

  /// No description provided for @locationPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Location Permission Required'**
  String get locationPermissionRequired;

  /// No description provided for @locationPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'To verify your location for this mission, the app needs access to your location. Please grant location permission in settings.'**
  String get locationPermissionDescription;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location access denied'**
  String get locationPermissionDenied;

  /// No description provided for @grantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get grantPermission;

  /// No description provided for @grantLocationPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Location Permission'**
  String get grantLocationPermission;

  /// No description provided for @missionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mission Completed'**
  String get missionCompleted;

  /// No description provided for @answerQuestion.
  ///
  /// In en, this message translates to:
  /// **'Answer Question'**
  String get answerQuestion;

  /// No description provided for @noCampaignsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No campaigns available at the moment'**
  String get noCampaignsAvailable;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Your Password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address below and we\'ll send you instructions to reset your password.'**
  String get forgotPasswordDescription;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @sendResetLinkSuccess.
  ///
  /// In en, this message translates to:
  /// **'If an account with that email exists, a password reset link has been sent.'**
  String get sendResetLinkSuccess;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgress;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @totalWalkWingCoins.
  ///
  /// In en, this message translates to:
  /// **'Total WalkWing Coins'**
  String get totalWalkWingCoins;

  /// No description provided for @totalCarbonCoins.
  ///
  /// In en, this message translates to:
  /// **'Total Carbon Coins'**
  String get totalCarbonCoins;

  /// No description provided for @todayCaloriesBurned.
  ///
  /// In en, this message translates to:
  /// **'Today Calories Burned'**
  String get todayCaloriesBurned;

  /// No description provided for @todayCarbonReduction.
  ///
  /// In en, this message translates to:
  /// **'Today Carbon Reduction'**
  String get todayCarbonReduction;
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
      <String>['en', 'th', 'zh'].contains(locale.languageCode);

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
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
