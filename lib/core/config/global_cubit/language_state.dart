
enum LanguageType { arabic, english }

enum LanguageStatus { initial, loading, success, failure }

class LanguageState {
  final LanguageType currentLanguage;
  final LanguageStatus status;
  final String? errorMessage;

  const LanguageState({
    this.currentLanguage = LanguageType.arabic,
    this.status = LanguageStatus.initial,
    this.errorMessage,
  });

  LanguageState copyWith({
    LanguageType? currentLanguage,
    LanguageStatus? status,
    String? errorMessage,
  }) {
    return LanguageState(
      currentLanguage: currentLanguage ?? this.currentLanguage,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [currentLanguage, status, errorMessage];
}