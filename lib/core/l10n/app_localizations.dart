import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @accountHolderName.
  ///
  /// In en, this message translates to:
  /// **'Account Holder Name'**
  String get accountHolderName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get accountNumber;

  /// No description provided for @accountStatus.
  ///
  /// In en, this message translates to:
  /// **'Account Status'**
  String get accountStatus;

  /// No description provided for @activateYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Activate Your Account'**
  String get activateYourAccount;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @addAnotherEmployee.
  ///
  /// In en, this message translates to:
  /// **'Add Another Employee'**
  String get addAnotherEmployee;

  /// No description provided for @addClientLocation.
  ///
  /// In en, this message translates to:
  /// **'Add Client Location'**
  String get addClientLocation;

  /// No description provided for @addContract.
  ///
  /// In en, this message translates to:
  /// **'+ Add Contract'**
  String get addContract;

  /// No description provided for @addRequest.
  ///
  /// In en, this message translates to:
  /// **'Add Request to Direct Manager'**
  String get addRequest;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addressEmployee.
  ///
  /// In en, this message translates to:
  /// **'Address: {address}'**
  String addressEmployee(String address);

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get addTask;

  /// No description provided for @addTaskImages.
  ///
  /// In en, this message translates to:
  /// **'Add Task Images'**
  String get addTaskImages;

  /// No description provided for @advances.
  ///
  /// In en, this message translates to:
  /// **'Advances'**
  String get advances;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @allFields.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allFields;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @areYouSureLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areYouSureLogout;

  /// No description provided for @assignTaskToEmployees.
  ///
  /// In en, this message translates to:
  /// **'Assign task to employee(s)'**
  String get assignTaskToEmployees;

  /// No description provided for @attendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance and Departure'**
  String get attendance;

  /// No description provided for @bankAccountUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Bank account updated successfully'**
  String get bankAccountUpdatedSuccessfully;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get bankName;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// No description provided for @birthDateHint.
  ///
  /// In en, this message translates to:
  /// **'4/5/1998'**
  String get birthDateHint;

  /// No description provided for @bounsDetuction.
  ///
  /// In en, this message translates to:
  /// **'Bonuses and Deductions'**
  String get bounsDetuction;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @carContract.
  ///
  /// In en, this message translates to:
  /// **'Car Contracts'**
  String get carContract;

  /// No description provided for @changeFingerPrint.
  ///
  /// In en, this message translates to:
  /// **'Change Fingerprint'**
  String get changeFingerPrint;

  /// No description provided for @changeImage.
  ///
  /// In en, this message translates to:
  /// **'Change Image'**
  String get changeImage;

  /// No description provided for @changeMode.
  ///
  /// In en, this message translates to:
  /// **'Change Mode'**
  String get changeMode;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @chooseEndTime.
  ///
  /// In en, this message translates to:
  /// **'Choose End Time'**
  String get chooseEndTime;

  /// No description provided for @chooseStartTime.
  ///
  /// In en, this message translates to:
  /// **'Choose Start Time'**
  String get chooseStartTime;

  /// No description provided for @chooseTaskType.
  ///
  /// In en, this message translates to:
  /// **'Choose Task Type'**
  String get chooseTaskType;

  /// No description provided for @clientImage.
  ///
  /// In en, this message translates to:
  /// **'Client Image'**
  String get clientImage;

  /// No description provided for @clientInfo.
  ///
  /// In en, this message translates to:
  /// **'Client Information'**
  String get clientInfo;

  /// No description provided for @clientName.
  ///
  /// In en, this message translates to:
  /// **'Client Name'**
  String get clientName;

  /// No description provided for @clientNumber.
  ///
  /// In en, this message translates to:
  /// **'Client Number'**
  String get clientNumber;

  /// No description provided for @clientRate.
  ///
  /// In en, this message translates to:
  /// **'Client Rating'**
  String get clientRate;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed Tasks'**
  String get completed;

  /// No description provided for @completedLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedLabel;

  /// No description provided for @contracts.
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get contracts;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @createdTasksByYou.
  ///
  /// In en, this message translates to:
  /// **'Tasks Created By You'**
  String get createdTasksByYou;

  /// No description provided for @createNewTask.
  ///
  /// In en, this message translates to:
  /// **'Create New Task'**
  String get createNewTask;

  /// No description provided for @createPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password and make sure you remember it'**
  String get createPasswordSubtitle;

  /// No description provided for @createPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createPasswordTitle;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @dontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAnAccount;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileTitle;

  /// No description provided for @editTask.
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get editTask;

  /// No description provided for @educationalQualification.
  ///
  /// In en, this message translates to:
  /// **'Educational Qualification'**
  String get educationalQualification;

  /// No description provided for @educationalQualificationHint.
  ///
  /// In en, this message translates to:
  /// **'Bachelor\'s Degree in Engineering'**
  String get educationalQualificationHint;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get emailHint;

  /// No description provided for @employeeImage.
  ///
  /// In en, this message translates to:
  /// **'Employee Image'**
  String get employeeImage;

  /// No description provided for @employeeInfo.
  ///
  /// In en, this message translates to:
  /// **'Employee Information'**
  String get employeeInfo;

  /// No description provided for @employeeName.
  ///
  /// In en, this message translates to:
  /// **'Employee Name'**
  String get employeeName;

  /// No description provided for @employeeNumber.
  ///
  /// In en, this message translates to:
  /// **'Employee Number'**
  String get employeeNumber;

  /// No description provided for @endTask.
  ///
  /// In en, this message translates to:
  /// **'End Task'**
  String get endTask;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @enterClientAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter Client Address'**
  String get enterClientAddress;

  /// No description provided for @enterClientName.
  ///
  /// In en, this message translates to:
  /// **'Enter Client Name'**
  String get enterClientName;

  /// No description provided for @enterClientNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Client Number'**
  String get enterClientNumber;

  /// No description provided for @enterEmployeeName.
  ///
  /// In en, this message translates to:
  /// **'Enter Employee Name'**
  String get enterEmployeeName;

  /// No description provided for @enterEmployeeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Employee Number'**
  String get enterEmployeeNumber;

  /// No description provided for @enterIdNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your ID number'**
  String get enterIdNumber;

  /// No description provided for @enterTaskDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter task details...'**
  String get enterTaskDetails;

  /// No description provided for @enterTitleAr.
  ///
  /// In en, this message translates to:
  /// **'Enter Title in Arabic'**
  String get enterTitleAr;

  /// No description provided for @enterTitleEn.
  ///
  /// In en, this message translates to:
  /// **'Enter Title in English'**
  String get enterTitleEn;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Code'**
  String get enterVerificationCode;

  /// No description provided for @entryTime.
  ///
  /// In en, this message translates to:
  /// **'Entry Time'**
  String get entryTime;

  /// No description provided for @errorArTitle.
  ///
  /// In en, this message translates to:
  /// **'Arabic title is required'**
  String get errorArTitle;

  /// No description provided for @errorDetails.
  ///
  /// In en, this message translates to:
  /// **'Details are required'**
  String get errorDetails;

  /// No description provided for @errorEndTime.
  ///
  /// In en, this message translates to:
  /// **'End time is required'**
  String get errorEndTime;

  /// No description provided for @errorEnTitle.
  ///
  /// In en, this message translates to:
  /// **'English title is required'**
  String get errorEnTitle;

  /// No description provided for @errorSelectClient.
  ///
  /// In en, this message translates to:
  /// **'Please select a client'**
  String get errorSelectClient;

  /// No description provided for @errorSelectEmployee.
  ///
  /// In en, this message translates to:
  /// **'Select at least one employee'**
  String get errorSelectEmployee;

  /// No description provided for @errorStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start date is required'**
  String get errorStartDate;

  /// No description provided for @errorStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start time is required'**
  String get errorStartTime;

  /// No description provided for @exitTime.
  ///
  /// In en, this message translates to:
  /// **'Exit Time'**
  String get exitTime;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get fullNameHint;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning, {name}'**
  String goodMorning(Object name);

  /// No description provided for @hey.
  ///
  /// In en, this message translates to:
  /// **'Hey,'**
  String get hey;

  /// No description provided for @holiday.
  ///
  /// In en, this message translates to:
  /// **'Holiday'**
  String get holiday;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @iban.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get iban;

  /// No description provided for @idNumber.
  ///
  /// In en, this message translates to:
  /// **'ID Number'**
  String get idNumber;

  /// No description provided for @idNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your ID number'**
  String get idNumberHint;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress Tasks'**
  String get inProgress;

  /// No description provided for @inProgressCategory.
  ///
  /// In en, this message translates to:
  /// **'In Progress Tasks'**
  String get inProgressCategory;

  /// No description provided for @inProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgressLabel;

  /// No description provided for @inProgressTask.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgressTask;

  /// No description provided for @issueImages.
  ///
  /// In en, this message translates to:
  /// **'Issue Images:'**
  String get issueImages;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageCode.
  ///
  /// In en, this message translates to:
  /// **'EN'**
  String get languageCode;

  /// No description provided for @late.
  ///
  /// In en, this message translates to:
  /// **'Late Tasks'**
  String get late;

  /// No description provided for @lateLabel.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get lateLabel;

  /// No description provided for @leaveBalance.
  ///
  /// In en, this message translates to:
  /// **'Leave Balance'**
  String get leaveBalance;

  /// No description provided for @leaveRequest.
  ///
  /// In en, this message translates to:
  /// **'Leave Request'**
  String get leaveRequest;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @loginSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Seamless Access to Your Financial World'**
  String get loginSubTitle;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @medicalInsurance.
  ///
  /// In en, this message translates to:
  /// **'Medical Insurance'**
  String get medicalInsurance;

  /// No description provided for @minimumLenght.
  ///
  /// In en, this message translates to:
  /// **'Your OTP must be 6 digits long'**
  String get minimumLenght;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @mobileNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number'**
  String get mobileNumberHint;

  /// No description provided for @moneyContract.
  ///
  /// In en, this message translates to:
  /// **'Financial Contracts'**
  String get moneyContract;

  /// No description provided for @myCv.
  ///
  /// In en, this message translates to:
  /// **'My CV'**
  String get myCv;

  /// No description provided for @nameEmployee.
  ///
  /// In en, this message translates to:
  /// **'Client: {name}'**
  String nameEmployee(String name);

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @nationalityEgyptian.
  ///
  /// In en, this message translates to:
  /// **'Egyptian'**
  String get nationalityEgyptian;

  /// No description provided for @nationalityJordanian.
  ///
  /// In en, this message translates to:
  /// **'Jordanian'**
  String get nationalityJordanian;

  /// No description provided for @nationalityOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get nationalityOther;

  /// No description provided for @nationalitySaudi.
  ///
  /// In en, this message translates to:
  /// **'Saudi'**
  String get nationalitySaudi;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @newPasswordConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get newPasswordConfirmation;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @noMoreTasks.
  ///
  /// In en, this message translates to:
  /// **'No more tasks'**
  String get noMoreTasks;

  /// No description provided for @noTasksFound.
  ///
  /// In en, this message translates to:
  /// **'No tasks found'**
  String get noTasksFound;

  /// No description provided for @notStarted.
  ///
  /// In en, this message translates to:
  /// **'Not Started Tasks'**
  String get notStarted;

  /// No description provided for @officialDocuments.
  ///
  /// In en, this message translates to:
  /// **'Official Documents'**
  String get officialDocuments;

  /// No description provided for @oldPassword.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get oldPassword;

  /// No description provided for @onboardingSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Experience hassle-free home and business maintenance with our expert team. We deliver professional services right when you need them.'**
  String get onboardingSubtitle1;

  /// No description provided for @onboardingSubtitle2.
  ///
  /// In en, this message translates to:
  /// **'Schedule maintenance services instantly through our user-friendly app. Choose from our wide range of professional services and get instant confirmations.'**
  String get onboardingSubtitle2;

  /// No description provided for @onboardingSubtitle3.
  ///
  /// In en, this message translates to:
  /// **'Rest assured with our certified professionals and satisfaction guarantee. We maintain the highest standards in every service we provide.'**
  String get onboardingSubtitle3;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Your Trusted Maintenance Partner in Saudi Arabia'**
  String get onboardingTitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Book Services with Just a Few Taps'**
  String get onboardingTitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Quality Service Guaranteed'**
  String get onboardingTitle3;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @otherEmployeeInfo.
  ///
  /// In en, this message translates to:
  /// **'Other Employee Information'**
  String get otherEmployeeInfo;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChangedSuccessfully;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @passwordRuleCapital.
  ///
  /// In en, this message translates to:
  /// **'Must contain at least one capital letter'**
  String get passwordRuleCapital;

  /// No description provided for @passwordRuleLength.
  ///
  /// In en, this message translates to:
  /// **'Must be at least 8 characters long'**
  String get passwordRuleLength;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @pendingLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingLabel;

  /// No description provided for @phoneCopied.
  ///
  /// In en, this message translates to:
  /// **'Phone Number Copied'**
  String get phoneCopied;

  /// No description provided for @phoneEmployee.
  ///
  /// In en, this message translates to:
  /// **'Phone: {phone}'**
  String phoneEmployee(String phone);

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCode;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Your Password'**
  String get resetYourPassword;

  /// No description provided for @resourcesContract.
  ///
  /// In en, this message translates to:
  /// **'Resource Contracts'**
  String get resourcesContract;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @retryLoadingEmployees.
  ///
  /// In en, this message translates to:
  /// **'Retry loading employees'**
  String get retryLoadingEmployees;

  /// No description provided for @retypeNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Re‑type New Password'**
  String get retypeNewPassword;

  /// No description provided for @salary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get salary;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Save New Password'**
  String get saveNewPassword;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search using tasks (late, not started, ...)'**
  String get searchHint;

  /// No description provided for @seeMore.
  ///
  /// In en, this message translates to:
  /// **'See More'**
  String get seeMore;

  /// No description provided for @selectEmployeeHint.
  ///
  /// In en, this message translates to:
  /// **'Select Employee'**
  String get selectEmployeeHint;

  /// No description provided for @selectEmployeesLabel.
  ///
  /// In en, this message translates to:
  /// **'Select Employee(s) for the Task'**
  String get selectEmployeesLabel;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signUpAgreement.
  ///
  /// In en, this message translates to:
  /// **'By signing up you agree to our'**
  String get signUpAgreement;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @startDateHint.
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD'**
  String get startDateHint;

  /// No description provided for @startTask.
  ///
  /// In en, this message translates to:
  /// **'Start Task'**
  String get startTask;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @successCreateTask.
  ///
  /// In en, this message translates to:
  /// **'Task completed successfully'**
  String get successCreateTask;

  /// No description provided for @successEditTask.
  ///
  /// In en, this message translates to:
  /// **'Task updated successfully'**
  String get successEditTask;

  /// No description provided for @taskDetails.
  ///
  /// In en, this message translates to:
  /// **'Task Details'**
  String get taskDetails;

  /// No description provided for @taskDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Task Details'**
  String get taskDetailsLabel;

  /// No description provided for @taskInfo.
  ///
  /// In en, this message translates to:
  /// **'Task Information'**
  String get taskInfo;

  /// No description provided for @taskName.
  ///
  /// In en, this message translates to:
  /// **'Task Name'**
  String get taskName;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @taskTitleAr.
  ///
  /// In en, this message translates to:
  /// **'Task Title (Arabic)'**
  String get taskTitleAr;

  /// No description provided for @taskTitleEn.
  ///
  /// In en, this message translates to:
  /// **'Task Title (English)'**
  String get taskTitleEn;

  /// No description provided for @taskType.
  ///
  /// In en, this message translates to:
  /// **'Task Type'**
  String get taskType;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @timeSelection.
  ///
  /// In en, this message translates to:
  /// **'Time Selection'**
  String get timeSelection;

  /// No description provided for @todayTasks.
  ///
  /// In en, this message translates to:
  /// **'Your Tasks Today'**
  String get todayTasks;

  /// No description provided for @totalTasksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} tasks'**
  String totalTasksCount(String count);

  /// No description provided for @toYourAccount.
  ///
  /// In en, this message translates to:
  /// **'to your account'**
  String get toYourAccount;

  /// No description provided for @typeInstallation.
  ///
  /// In en, this message translates to:
  /// **'Installation'**
  String get typeInstallation;

  /// No description provided for @typeMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get typeMaintenance;

  /// No description provided for @typeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get typeOther;

  /// No description provided for @typeServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get typeServices;

  /// No description provided for @updateAccount.
  ///
  /// In en, this message translates to:
  /// **'Update Your Account'**
  String get updateAccount;

  /// No description provided for @uploadContract.
  ///
  /// In en, this message translates to:
  /// **'Upload Contract'**
  String get uploadContract;

  /// No description provided for @validatorEmptyField.
  ///
  /// In en, this message translates to:
  /// **'This field cannot be empty.'**
  String get validatorEmptyField;

  /// No description provided for @validatorEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email.'**
  String get validatorEnterEmail;

  /// No description provided for @validatorEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get validatorEnterPassword;

  /// No description provided for @validatorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address.'**
  String get validatorInvalidEmail;

  /// No description provided for @validatorInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number.'**
  String get validatorInvalidNumber;

  /// No description provided for @validatorInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number.'**
  String get validatorInvalidPhone;

  /// No description provided for @validatorPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long.'**
  String get validatorPasswordTooShort;

  /// No description provided for @verficationDescription.
  ///
  /// In en, this message translates to:
  /// **'Please send the OTP that was sent to your registered WhatsApp number as per the contract.'**
  String get verficationDescription;

  /// No description provided for @verificationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Verification Successful!'**
  String get verificationSuccess;

  /// No description provided for @verificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get verificationTitle;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @waitingTasks.
  ///
  /// In en, this message translates to:
  /// **'Waiting Tasks'**
  String get waitingTasks;

  /// No description provided for @working.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get working;

  /// No description provided for @workingTime.
  ///
  /// In en, this message translates to:
  /// **'Working Hours'**
  String get workingTime;

  /// No description provided for @writeYourNoteshere.
  ///
  /// In en, this message translates to:
  /// **'Write your notes here'**
  String get writeYourNoteshere;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your Account'**
  String get yourAccount;

  /// No description provided for @yourPassword.
  ///
  /// In en, this message translates to:
  /// **'Your Password'**
  String get yourPassword;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
