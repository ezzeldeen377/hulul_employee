import 'package:hulul_employee/features/auth/data/models/base_response.dart';

class BankAccount {
  final String? bankName;
  final String? accountNumber;
  final String? iban;
  final String? accountHolderName;
  final String? currency;
  final String? status;

  BankAccount({
    this.bankName,
    this.accountNumber,
    this.iban,
    this.accountHolderName,
    this.currency,
    this.status,
  });

  factory BankAccount.fromJson(Map<String, dynamic> json) {
    return BankAccount(
      bankName: json['bank_name'],
      accountNumber: json['account_number'],
      iban: json['iban'],
      accountHolderName: json['account_holder_name'],
      currency: json['currency'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bank_name': bankName,
      'account_number': accountNumber,
      'iban': iban,
      'account_holder_name': accountHolderName,
      'currency': currency,
      'status': status,
    };
  }
}

class BankAccountResponse extends BaseResponse {
  final BankAccount? data;

  BankAccountResponse({
    required super.status,
    required super.message,
    this.data,
  });

  factory BankAccountResponse.fromJson(Map<String, dynamic> json) {
    return BankAccountResponse(
      status: json['success'] ?? json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? BankAccount.fromJson(json['data']) : null,
    );
  }
}
