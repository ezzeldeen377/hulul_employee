import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:injectable/injectable.dart';
import 'language_state.dart';

@lazySingleton
class LanguageCubit extends Cubit<LanguageState> with SafeEmitMixin<LanguageState> {
  final FlutterSecureStorage storage;
  static const String _languageKey = 'selected_language';

  LanguageCubit(this.storage) : super(const LanguageState()) {
    _initLanguage();
  }

  Future<void> _initLanguage() async {
    try {
      final savedLanguage = await storage.read(key: _languageKey);
      if (savedLanguage != null) {
        emit(state.copyWith(
          currentLanguage: savedLanguage == 'ar' 
              ? LanguageType.arabic 
              : LanguageType.english
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        status: LanguageStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> changeLanguage(LanguageType newLanguage) async {
    try {
      emit(state.copyWith(status: LanguageStatus.loading));
      
      // Save the new language preference
      await storage.write(
        key: _languageKey,
        value: newLanguage == LanguageType.arabic ? 'ar' : 'en'
      );

      emit(state.copyWith(
        currentLanguage: newLanguage,
        status: LanguageStatus.success,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: LanguageStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Locale get currentLocale => state.currentLanguage == LanguageType.arabic 
      ? const Locale('ar') 
      : const Locale('en');

  bool get isArabic => state.currentLanguage == LanguageType.arabic;
}