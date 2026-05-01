import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/image_pick_helper.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_field.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/edit_profile/edit_profile_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  void initState() {
    super.initState();
    final user = context.read<GlobalCubit>().state.user;
    if (user != null) {
      context.read<EditProfileCubit>().init(user);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditProfileCubit, EditProfileState>(
      listener: (context, state) {
        if (state.status == ViewStatus.success) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final cubit = context.read<EditProfileCubit>();
        final user = context.read<GlobalCubit>().state.user;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.darkBlack,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              AppStrings.instance.editProfileTitle,
              style: AppTextStyles.fontNotoSans20DarkBlackBold,
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.orange, width: 2),
                        ),
                        child: ClipOval(
                          child:
                              state.profilePhotoPath != null
                                  ? Image.file(
                                    File(state.profilePhotoPath!),
                                    fit: BoxFit.cover,
                                  )
                                  : CachedNetworkImage(
                                    imageUrl: user?.profilePhotoPath ?? '',
                                    fit: BoxFit.cover,
                                    placeholder:
                                        (context, url) => const Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                    errorWidget:
                                        (context, url, error) => Icon(
                                          Icons.person,
                                          size: 50.r,
                                          color: AppColors.grey,
                                        ),
                                  ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () async {
                            final image =
                                await ImagePickHelper.pickImageFromGallery();
                            if (image != null) {
                              cubit.profilePhotoChanged(image.path);
                            }
                          },
                          child: Container(
                            width: 30.w,
                            height: 30.w,
                            padding: EdgeInsets.all(5.r),
                            decoration: const BoxDecoration(
                              color: AppColors.orange,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              AppIcons.edit,
                              colorFilter: const ColorFilter.mode(
                                AppColors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),

                Text(
                  AppStrings.instance.fullName,
                  style: AppTextStyles.fontNotoSans14DarkBlackBold,
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: cubit.fullNameController,
                  hintText: AppStrings.instance.fullNameHint,
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 10.w,
                    ),
                    child: SvgPicture.asset(
                      AppIcons.user,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                ),

                SizedBox(height: 12.h),

                Text(
                  AppStrings.instance.idNumber,
                  style: AppTextStyles.fontNotoSans14DarkBlackBold,
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: cubit.idNumberController,
                  isEnabled: false,
                  hintText: AppStrings.instance.idNumberHint,
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 10.w,
                    ),
                    child: SvgPicture.asset(
                      AppIcons.id,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(height: 12.h),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.instance.mobileNumber,
                            style: AppTextStyles.fontNotoSans14DarkBlackBold,
                          ),
                          SizedBox(height: 8.h),
                          CustomTextField(
                            controller: cubit.mobileController,
                            hintText: AppStrings.instance.mobileNumberHint,
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 10.h,
                              ),
                              child: SvgPicture.asset(
                                AppIcons.phone,
                                width: 20.w,
                                height: 20.h,
                              ),
                            ),
                            keyboardType: TextInputType.phone,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.instance.nationality,
                            style: AppTextStyles.fontNotoSans14DarkBlackBold,
                          ),
                          SizedBox(height: 8.h),
                          CustomDropdownField<String>(
                            isEnabled: false,
                            value: cubit.selectedNationality,
                            items: const [
                              'saudi',
                              'egyption',
                              'المملكة العربية السعودية',
                              'Egyptian',
                              'Saudi Arabia',
                            ],
                            itemLabelBuilder: (nat) {
                              if (nat == 'saudi' ||
                                  nat == 'Saudi Arabia' ||
                                  nat == 'المملكة العربية السعودية') {
                                return AppStrings.instance.nationalitySaudi;
                              }
                              if (nat == 'egyption' || nat == 'Egyptian') {
                                return AppStrings.instance.nationalityEgyptian;
                              }
                              return nat;
                            },
                            onChanged: (val) {
                              if (val != null) cubit.nationalityChanged(val);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                Text(
                  AppStrings.instance.email,
                  style: AppTextStyles.fontNotoSans14DarkBlackBold,
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: cubit.emailController,
                  hintText: AppStrings.instance.emailHint,
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 10.w,
                    ),
                    child: SvgPicture.asset(
                      AppIcons.email,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),

                SizedBox(height: 16.h),

                Text(
                  AppStrings.instance.educationalQualification,
                  style: AppTextStyles.fontNotoSans14DarkBlackBold,
                ),
                SizedBox(height: 8.h),
                CustomTextField(
                  controller: cubit.moduleController,
                  hintText: "Bachelor's Degree in Engineering",
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 10.w,
                    ),
                    child: Icon(
                      Icons.school,
                      color: AppColors.darkBlack,
                      size: 20.r,
                    ),
                  ),
                ),

                SizedBox(height: 16.h),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.instance.birthDate,
                            style: AppTextStyles.fontNotoSans14DarkBlackBold,
                          ),
                          SizedBox(height: 8.h),
                          CustomTextField(
                            controller: cubit.birthDateController,
                            isEnabled: false,
                            hintText: "4/5/1998",
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.h,
                                vertical: 10.w,
                              ),
                              child: Icon(
                                Icons.calendar_today,
                                color: AppColors.darkBlack,
                                size: 20.r,
                              ),
                            ),
                            readOnly: true,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.instance.gender,
                            style: AppTextStyles.fontNotoSans14DarkBlackBold,
                          ),
                          SizedBox(height: 8.h),
                          CustomDropdownField<String>(
                            isEnabled: false,
                            value: cubit.selectedGender,
                            items: const ['Male', 'Female', 'ذكر', 'أنثى'],
                            itemLabelBuilder: (sex) {
                              if (sex == 'Male' || sex == 'ذكر') {
                                return AppStrings.instance.genderMale;
                              }
                              if (sex == 'Female' || sex == 'أنثى') {
                                return AppStrings.instance.genderFemale;
                              }
                              return sex;
                            },
                            onChanged: (val) {
                              if (val != null) cubit.genderChanged(val);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                if (state.status == ViewStatus.failure) ...[
                  SizedBox(height: 16.h),
                  Center(
                    child: Text(
                      state.message ?? '',
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                ],

                SizedBox(height: 32.h),

                CustomButton(
                  text: AppStrings.instance.updateAccount,
                  gradientColors: AppColors.orangeGradient,
                  isLoading: state.status == ViewStatus.loading,
                  onPressed: () {
                    cubit.updateProfile();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
