import 'package:flutter/material.dart';
import 'package:hulul_employee/core/l10n/app_localizations.dart';

class AppStrings {
 static AppStrings? _instance;
  
  // Localization instance
  late AppLocalizations _l10n;
  
  // Private constructor
  AppStrings._();
  
  // Factory constructor
  static AppStrings get instance {
    if (_instance == null) {
      throw Exception("AppStrings not initialized. Call AppStrings.init(context) first.");
    }
    return _instance!;
  }
  
  // Initialize with context
  static void init(BuildContext context) {
    _instance ??= AppStrings._();
    _instance!._l10n = AppLocalizations.of(context)!;
  }
  String get languageCode => _l10n.languageCode;
  String get active => _l10n.active;
  String get yourAccount => _l10n.yourAccount;
  String get editProfileTitle => _l10n.editProfileTitle;
  String get fullName => _l10n.fullName;
  String get fullNameHint => _l10n.fullNameHint;
  String get idNumber => _l10n.idNumber;
  String get idNumberHint => _l10n.idNumberHint;
  String get mobileNumber => _l10n.mobileNumber;
  String get mobileNumberHint => _l10n.mobileNumberHint;
  String get email => _l10n.email;
  String get emailHint => _l10n.emailHint;
  String get updateAccount => _l10n.updateAccount;
  String get enterIdNumber => _l10n.enterIdNumber;
  String get signUpAgreement => _l10n.signUpAgreement;
  String get termsOfUse => _l10n.termsOfUse;
  String get and => _l10n.and;
  String get privacyPolicy => _l10n.privacyPolicy;
  String get activateYourAccount => _l10n.activateYourAccount;
  String get alreadyHaveAccount => _l10n.alreadyHaveAccount;
  String get signIn => _l10n.signIn;
  String get verificationTitle => _l10n.verificationTitle;
  String get verficationDescription => _l10n.verficationDescription;
  String get enterVerificationCode => _l10n.enterVerificationCode;
  String get verify => _l10n.verify;
  String get resendCode => _l10n.resendCode;
  String get minimumLenght => _l10n.minimumLenght;
  String get verificationSuccess => _l10n.verificationSuccess;
  String get done => _l10n.done;
  String get password => _l10n.password;
  String get passwordHint => _l10n.passwordHint;
  String get hey => _l10n.hey;
  String get toYourAccount => _l10n.toYourAccount;
  String get loginSubTitle => _l10n.loginSubTitle;
  String get forgotPassword => _l10n.forgotPassword;
  String get rememberMe => _l10n.rememberMe;
  String get createAccount => _l10n.createAccount;
  String get dontHaveAnAccount => _l10n.dontHaveAnAccount;
  String get next => _l10n.next;
  String get reset => _l10n.reset;
  String get yourPassword => _l10n.yourPassword;
  String get resetYourPassword => _l10n.resetYourPassword;
  String get createPasswordTitle => _l10n.createPasswordTitle;
  String get createPasswordSubtitle => _l10n.createPasswordSubtitle;
  String get newPassword => _l10n.newPassword;
  String get retypeNewPassword => _l10n.retypeNewPassword;
  String get passwordRuleLength => _l10n.passwordRuleLength;
  String get passwordRuleCapital => _l10n.passwordRuleCapital;
  String get saveNewPassword => _l10n.saveNewPassword;
  String get onboardingTitle1 => _l10n.onboardingTitle1;
  String get onboardingSubtitle1 => _l10n.onboardingSubtitle1;
  String get onboardingTitle2 => _l10n.onboardingTitle2;
  String get onboardingSubtitle2 => _l10n.onboardingSubtitle2;
  String get onboardingTitle3 => _l10n.onboardingTitle3;
  String get onboardingSubtitle3 => _l10n.onboardingSubtitle3;
  String get nationality => _l10n.nationality;
  String get educationalQualification => _l10n.educationalQualification;
  String get educationalQualificationHint => _l10n.educationalQualificationHint;
  String get birthDate => _l10n.birthDate;
  String get birthDateHint => _l10n.birthDateHint;
  String get gender => _l10n.gender;
}