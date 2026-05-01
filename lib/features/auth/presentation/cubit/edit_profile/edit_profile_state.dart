import 'package:hulul_employee/core/constants/enums.dart';

class EditProfileState {
  final ViewStatus status;
  final String? message;
  final String? profilePhotoPath;

  const EditProfileState({
    this.status = ViewStatus.initial,
    this.message,
    this.profilePhotoPath,
  });

  EditProfileState copyWith({
    ViewStatus? status,
    String? message,
    String? profilePhotoPath,
  }) {
    return EditProfileState(
      status: status ?? this.status,
      message: message ?? this.message,
      profilePhotoPath: profilePhotoPath ?? this.profilePhotoPath,
    );
  }
}
