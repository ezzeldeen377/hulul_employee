import 'package:hulul_employee/core/constants/enums.dart';

class VerifyArgs {
  final String phone;
  final VerificationType type;
  final String? resetToken;

  VerifyArgs({
    required this.phone,
    required this.type,
    this.resetToken,
  });
}
