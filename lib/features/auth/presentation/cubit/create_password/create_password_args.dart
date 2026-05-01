class CreatePasswordArgs {
  final String nationalId;
  final bool isReset;
  final String? token;

  CreatePasswordArgs({
    required this.nationalId,
    this.isReset = false,
    this.token,
  });
}
