import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';
import 'package:hulul_employee/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/edit_profile/edit_profile_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditProfileCubit extends Cubit<EditProfileState>
    with SafeEmitMixin<EditProfileState> {
  final AuthRepository repository;
  final GlobalCubit globalCubit;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController idNumberController = TextEditingController();
  final TextEditingController moduleController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();

  String selectedNationality = 'saudi';
  String selectedGender = 'Male';

  EditProfileCubit(this.repository, this.globalCubit)
    : super(const EditProfileState());

  void init(UserData user) {
    fullNameController.text = user.name ?? '';
    emailController.text = user.email ?? '';
    mobileController.text = user.phone ?? '';
    idNumberController.text = user.nationalId ?? '';
    moduleController.text = user.module ?? '';
    selectedNationality = user.nationality ?? 'saudi';
    // birthDate and gender may need to be handled if they are in the model or via custom logic
    emit(state.copyWith(status: ViewStatus.initial));
  }

  void profilePhotoChanged(String path) {
    emit(state.copyWith(profilePhotoPath: path));
  }

  void nationalityChanged(String val) {
    selectedNationality = val;
    emit(state.copyWith(status: ViewStatus.initial));
  }

  void genderChanged(String val) {
    selectedGender = val;
    emit(state.copyWith(status: ViewStatus.initial));
  }

  Future<void> updateProfile() async {
    final token = globalCubit.state.token;
    if (token == null) {
      emit(state.copyWith(status: ViewStatus.failure, message: 'Unauthorized'));
      return;
    }

    emit(state.copyWith(status: ViewStatus.loading));

    final result = await repository.updateProfile(
      token: token,
      nameEn: fullNameController.text,
      nameAr: fullNameController.text,
      email: emailController.text,
      phone: mobileController.text,
      profilePhotoPath: state.profilePhotoPath,
    );

    result.fold(
      (l) => emit(state.copyWith(status: ViewStatus.failure, message: l.message)),
      (r) async {
        if (r.data != null) {
          await globalCubit.saveUserSession(r.data!, token);
        }
        emit(state.copyWith(status: ViewStatus.success));
      },
    );
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    idNumberController.dispose();
    moduleController.dispose();
    birthDateController.dispose();
    return super.close();
  }
}
