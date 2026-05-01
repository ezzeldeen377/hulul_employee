import 'package:flutter/material.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/l10n/app_localizations.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';

class AppStrings {
  static AppStrings? _instance;

  // Localization instance
  late AppLocalizations _l10n;

  // Private constructor
  AppStrings._();

  // Factory constructor
  static AppStrings get instance {
    if (_instance == null) {
      throw Exception(
        "AppStrings not initialized. Call AppStrings.init(context) first.",
      );
    }
    return _instance!;
  }

  // Initialize with context
  static void init(BuildContext context) {
    _instance ??= AppStrings._();
    _instance!._l10n = AppLocalizations.of(context)!;
  }

  String get activateYourAccount => _l10n.activateYourAccount;
  String get active => _l10n.active;
  String get addAnotherEmployee => _l10n.addAnotherEmployee;
  String get addClientLocation => _l10n.addClientLocation;
  String get addContract => _l10n.addContract;
  String get addRequest => _l10n.addRequest;
  String get address => _l10n.address;
  String get cancel => _l10n.cancel;
  String get areYouSureLogout => _l10n.areYouSureLogout;
  String getAddressEmployee(String address) => _l10n.addressEmployee(address);
  String get addTask => _l10n.addTask;
  String get addTaskImages => _l10n.addTaskImages;
  String get advances => _l10n.advances;
  String get allFields => _l10n.allFields;
  String get alreadyHaveAccount => _l10n.alreadyHaveAccount;
  String get and => _l10n.and;
  String get arabic => _l10n.arabic;
  String get attendance => _l10n.attendance;
  String get birthDate => _l10n.birthDate;
  String get birthDateHint => _l10n.birthDateHint;
  String get day => _l10n.day;
  String get entryTime => _l10n.entryTime;
  String get exitTime => _l10n.exitTime;
  String get working => _l10n.working;
  String get holiday => _l10n.holiday;
  String get bounsDetuction => _l10n.bounsDetuction;
  String get calendar => _l10n.calendar;
  String get carContract => _l10n.carContract;
  String get changeFingerPrint => _l10n.changeFingerPrint;
  String get changeImage => _l10n.changeImage;
  String get changeMode => _l10n.changeMode;
  String get changePassword => _l10n.changePassword;
  String get chooseEndTime => _l10n.chooseEndTime;
  String get chooseStartTime => _l10n.chooseStartTime;
  String get chooseTaskType => _l10n.chooseTaskType;
  String get clientImage => _l10n.clientImage;
  String get clientInfo => _l10n.clientInfo;
  String get clientName => _l10n.clientName;
  String get clientNumber => _l10n.clientNumber;
  String get clientRate => _l10n.clientRate;
  String get completed => _l10n.completed;
  String get contracts => _l10n.contracts;
  String get createAccount => _l10n.createAccount;
  String get createNewTask => _l10n.createNewTask;
  String get createPasswordSubtitle => _l10n.createPasswordSubtitle;
  String get createPasswordTitle => _l10n.createPasswordTitle;
  String get done => _l10n.done;
  String get dontHaveAnAccount => _l10n.dontHaveAnAccount;
  String get editProfileTitle => _l10n.editProfileTitle;
  String get editTask => _l10n.editTask;
  String get educationalQualification => _l10n.educationalQualification;
  String get educationalQualificationHint => _l10n.educationalQualificationHint;
  String get email => _l10n.email;
  String get emailHint => _l10n.emailHint;
  String get employeeImage => _l10n.employeeImage;
  String get employeeInfo => _l10n.employeeInfo;
  String get employeeName => _l10n.employeeName;
  String get employeeNumber => _l10n.employeeNumber;
  String get endTask => _l10n.endTask;
  String get english => _l10n.english;
  String get status => _l10n.status;
  String get enterClientAddress => _l10n.enterClientAddress;
  String get enterClientName => _l10n.enterClientName;
  String get enterClientNumber => _l10n.enterClientNumber;
  String get enterEmployeeName => _l10n.enterEmployeeName;
  String get enterEmployeeNumber => _l10n.enterEmployeeNumber;
  String get enterIdNumber => _l10n.enterIdNumber;
  String get enterVerificationCode => _l10n.enterVerificationCode;
  String get forgotPassword => _l10n.forgotPassword;
  String get fullName => _l10n.fullName;
  String get fullNameHint => _l10n.fullNameHint;
  String get gender => _l10n.gender;
  String get genderFemale => _l10n.genderFemale;
  String get genderMale => _l10n.genderMale;
  String getGoodMorning(String name) => _l10n.goodMorning(name);
  String get hey => _l10n.hey;
  String get home => _l10n.home;
  String get idNumber => _l10n.idNumber;
  String get idNumberHint => _l10n.idNumberHint;
  String get inProgress => _l10n.inProgress;
  String get inProgressTask => _l10n.inProgressTask;
  String get issueImages => _l10n.issueImages;
  String get language => _l10n.language;
  String get languageCode => _l10n.languageCode;
  String get late => _l10n.late;
  String get leaveBalance => _l10n.leaveBalance;
  String get leaveRequest => _l10n.leaveRequest;
  String get location => _l10n.location;
  String get loginSubTitle => _l10n.loginSubTitle;
  String get logout => _l10n.logout;
  String get medicalInsurance => _l10n.medicalInsurance;
  String get minimumLenght => _l10n.minimumLenght;
  String get mobileNumber => _l10n.mobileNumber;
  String get mobileNumberHint => _l10n.mobileNumberHint;
  String get moneyContract => _l10n.moneyContract;
  String get myCv => _l10n.myCv;
  String getNameEmployee(String name) => _l10n.nameEmployee(name);
  String get nationality => _l10n.nationality;
  String get nationalityEgyptian => _l10n.nationalityEgyptian;
  String get nationalityJordanian => _l10n.nationalityJordanian;
  String get nationalityOther => _l10n.nationalityOther;
  String get nationalitySaudi => _l10n.nationalitySaudi;
  String get newPassword => _l10n.newPassword;
  String get oldPassword => _l10n.oldPassword;
  String get newPasswordConfirmation => _l10n.newPasswordConfirmation;
  String get passwordsDoNotMatch => _l10n.passwordsDoNotMatch;
  String get passwordChangedSuccessfully => _l10n.passwordChangedSuccessfully;
  String get bankName => _l10n.bankName;
  String get accountNumber => _l10n.accountNumber;
  String get iban => _l10n.iban;
  String get accountHolderName => _l10n.accountHolderName;
  String get currency => _l10n.currency;
  String get accountStatus => _l10n.accountStatus;
  String get inactive => _l10n.inactive;
  String get bankAccountUpdatedSuccessfully =>
      _l10n.bankAccountUpdatedSuccessfully;
  String get next => _l10n.next;
  String get notStarted => _l10n.notStarted;
  String get officialDocuments => _l10n.officialDocuments;
  String get onboardingSubtitle1 => _l10n.onboardingSubtitle1;
  String get onboardingSubtitle2 => _l10n.onboardingSubtitle2;
  String get onboardingSubtitle3 => _l10n.onboardingSubtitle3;
  String get onboardingTitle1 => _l10n.onboardingTitle1;
  String get onboardingTitle2 => _l10n.onboardingTitle2;
  String get onboardingTitle3 => _l10n.onboardingTitle3;
  String get orders => _l10n.orders;
  String get otherEmployeeInfo => _l10n.otherEmployeeInfo;
  String get password => _l10n.password;
  String get passwordHint => _l10n.passwordHint;
  String get passwordRuleCapital => _l10n.passwordRuleCapital;
  String get passwordRuleLength => _l10n.passwordRuleLength;
  String get phoneCopied => _l10n.phoneCopied;
  String getPhoneEmployee(String phone) => _l10n.phoneEmployee(phone);
  String get priority => _l10n.priority;
  String get privacyPolicy => _l10n.privacyPolicy;
  String get rememberMe => _l10n.rememberMe;
  String get resendCode => _l10n.resendCode;
  String get reset => _l10n.reset;
  String get resetYourPassword => _l10n.resetYourPassword;
  String get resourcesContract => _l10n.resourcesContract;
  String get retypeNewPassword => _l10n.retypeNewPassword;
  String get salary => _l10n.salary;
  String get saveNewPassword => _l10n.saveNewPassword;
  String get searchHint => _l10n.searchHint;
  String get seeMore => _l10n.seeMore;
  String get selectLanguage => _l10n.selectLanguage;
  String get settings => _l10n.settings;
  String get signIn => _l10n.signIn;
  String get signUpAgreement => _l10n.signUpAgreement;
  String get startTask => _l10n.startTask;
  String get successCreateTask => _l10n.successCreateTask;
  String get taskDetails => _l10n.taskDetails;
  String get taskInfo => _l10n.taskInfo;
  String get taskName => _l10n.taskName;
  String get tasks => _l10n.tasks;
  String get taskType => _l10n.taskType;
  String get termsOfUse => _l10n.termsOfUse;
  String get timeSelection => _l10n.timeSelection;
  String get todayTasks => _l10n.todayTasks;
  String get toYourAccount => _l10n.toYourAccount;
  String get updateAccount => _l10n.updateAccount;
  String get uploadContract => _l10n.uploadContract;
  String get verficationDescription => _l10n.verficationDescription;
  String get verificationSuccess => _l10n.verificationSuccess;
  String get verificationTitle => _l10n.verificationTitle;
  String get verify => _l10n.verify;
  String get workingTime => _l10n.workingTime;
  String get writeYourNoteshere => _l10n.writeYourNoteshere;
  String get yourAccount => _l10n.yourAccount;
  String get yourPassword => _l10n.yourPassword;
  String get taskTitleAr => _l10n.taskTitleAr;
  String get enterTitleAr => _l10n.enterTitleAr;
  String get taskTitleEn => _l10n.taskTitleEn;
  String get enterTitleEn => _l10n.enterTitleEn;
  String get typeServices => _l10n.typeServices;
  String get typeMaintenance => _l10n.typeMaintenance;
  String get typeInstallation => _l10n.typeInstallation;
  String get typeOther => _l10n.typeOther;
  String get startDate => _l10n.startDate;
  String get startDateHint => _l10n.startDateHint;
  String get taskDetailsLabel => _l10n.taskDetailsLabel;
  String get enterTaskDetails => _l10n.enterTaskDetails;
  String get selectEmployeesLabel => _l10n.selectEmployeesLabel;
  String get selectEmployeeHint => _l10n.selectEmployeeHint;
  String get retryLoadingEmployees => _l10n.retryLoadingEmployees;
  String get save => _l10n.save;
  String get successEditTask => _l10n.successEditTask;
  String get validatorEmptyField => _l10n.validatorEmptyField;
  String get validatorInvalidPhone => _l10n.validatorInvalidPhone;
  String get validatorInvalidNumber => _l10n.validatorInvalidNumber;
  String get validatorEnterEmail => _l10n.validatorEnterEmail;
  String get validatorInvalidEmail => _l10n.validatorInvalidEmail;
  String get validatorEnterPassword => _l10n.validatorEnterPassword;
  String get validatorPasswordTooShort => _l10n.validatorPasswordTooShort;
  String get errorSelectClient => _l10n.errorSelectClient;
  String get errorArTitle => _l10n.errorArTitle;
  String get errorEnTitle => _l10n.errorEnTitle;
  String get errorStartDate => _l10n.errorStartDate;
  String get errorStartTime => _l10n.errorStartTime;
  String get errorEndTime => _l10n.errorEndTime;
  String get errorSelectEmployee => _l10n.errorSelectEmployee;
  String get errorDetails => _l10n.errorDetails;
  String get somethingWentWrong => _l10n.somethingWentWrong;
  String get retry => _l10n.retry;
  String get noTasksFound => _l10n.noTasksFound;
  String get noMoreTasks => _l10n.noMoreTasks;
  String get inProgressCategory => _l10n.inProgressCategory;
  String get assignTaskToEmployees => _l10n.assignTaskToEmployees;
  String get waitingTasks => _l10n.waitingTasks;
  String get createdTasksByYou => _l10n.createdTasksByYou;
  String get all => _l10n.all;
  String get pendingLabel => _l10n.pendingLabel;
  String get inProgressLabel => _l10n.inProgressLabel;
  String get completedLabel => _l10n.completedLabel;
  String get lateLabel => _l10n.lateLabel;
  String getTotalTasksCount(String count) => _l10n.totalTasksCount(count);

  static const String darkMapStyle = '''
  [
    {"elementType":"geometry","stylers":[{"color":"#242f3e"}]},
    {"elementType":"labels.text.fill","stylers":[{"color":"#746855"}]},
    {"elementType":"labels.text.stroke","stylers":[{"color":"#242f3e"}]},
    {"featureType":"administrative.locality","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"poi","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#263c3f"}]},
    {"featureType":"poi.park","elementType":"labels.text.fill","stylers":[{"color":"#6b9a76"}]},
    {"featureType":"road","elementType":"geometry","stylers":[{"color":"#38414e"}]},
    {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#212a37"}]},
    {"featureType":"road","elementType":"labels.text.fill","stylers":[{"color":"#9ca5b3"}]},
    {"featureType":"road.highway","elementType":"geometry","stylers":[{"color":"#746855"}]},
    {"featureType":"road.highway","elementType":"geometry.stroke","stylers":[{"color":"#1f2835"}]},
    {"featureType":"road.highway","elementType":"labels.text.fill","stylers":[{"color":"#f3d19c"}]},
    {"featureType":"transit","elementType":"geometry","stylers":[{"color":"#2f3948"}]},
    {"featureType":"transit.station","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"water","elementType":"geometry","stylers":[{"color":"#17263c"}]},
    {"featureType":"water","elementType":"labels.text.fill","stylers":[{"color":"#515c6d"}]},
    {"featureType":"water","elementType":"labels.text.stroke","stylers":[{"color":"#17263c"}]}
  ]
  ''';
}

enum TaskStatus { late, inProgress, completed, notStarted }

extension TaskStatusExtension on TaskStatus {
  String get title {
    switch (this) {
      case TaskStatus.late:
        return AppStrings.instance.late;
      case TaskStatus.inProgress:
        return AppStrings.instance.inProgress;
      case TaskStatus.completed:
        return AppStrings.instance.completed;
      case TaskStatus.notStarted:
        return AppStrings.instance.notStarted;
    }
  }

  Color get color {
    switch (this) {
      case TaskStatus.late:
        return AppColors.lateTasksColor;
      case TaskStatus.inProgress:
        return AppColors.workingTaskColor;
      case TaskStatus.completed:
        return AppColors.doneTasksColor;
      case TaskStatus.notStarted:
        return AppColors.notStartingTasksColor;
    }
  }

  LinearGradient get gradient {
    switch (this) {
      case TaskStatus.late:
        return AppColors.lateTasksBackground;
      case TaskStatus.inProgress:
        return AppColors.workingTasksBackground;
      case TaskStatus.completed:
        return AppColors.doneTasksBackground;
      case TaskStatus.notStarted:
        return AppColors.notStartingTasksBackground;
    }
  }

  String get buttonText {
    switch (this) {
      case TaskStatus.late:
        return AppStrings.instance.startTask;
      case TaskStatus.inProgress:
        return AppStrings.instance.inProgressTask;
      case TaskStatus.completed:
        return "";
      case TaskStatus.notStarted:
        return AppStrings.instance.startTask;
    }
  }

  IconData get iconButton {
    switch (this) {
      case TaskStatus.late:
        return Icons.play_circle_outline;
      case TaskStatus.inProgress:
        return Icons.pause_circle_outline;
      case TaskStatus.completed:
        return Icons.done;
      case TaskStatus.notStarted:
        return Icons.play_circle_outline;
    }
  }

  String get icon {
    switch (this) {
      case TaskStatus.late:
        return AppIcons.lateFilled;
      case TaskStatus.inProgress:
        return AppIcons.resettingsFilled;
      case TaskStatus.completed:
        return AppIcons.checkFilled;
      case TaskStatus.notStarted:
        return AppIcons.clockFilled;
    }
  }

  bool get isLate => this == TaskStatus.late;
  bool get isInProgress => this == TaskStatus.inProgress;
  bool get isCompleted => this == TaskStatus.completed;
  bool get isNotStarted => this == TaskStatus.notStarted;
}

enum DropdownAlignment { start, end }
