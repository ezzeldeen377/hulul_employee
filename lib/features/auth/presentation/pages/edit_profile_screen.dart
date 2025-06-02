import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/image_pick_helper.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_field.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/view_full_image.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _educationController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();

  String _selectedNationality = 'egyption';
  String _selectedSex = 'Male';
  XFile? _image;
  @override
  void dispose() {
    _fullNameController.dispose();
    _idNumberController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _educationController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.darkBlack),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          AppStrings.instance.editProfileTitle,
          style: AppTextStyles.fontNotoSans20DarkBlackBold,
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  if (_image != null) {
                    context.push(ViewFullImage(imageUrl: _image!.path));
                  }
                },
                child: Container(
                  width: 45.w,
                  height: 45.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image:
                        _image != null
                            ? DecorationImage(
                              image: FileImage(File(_image!.path)),
                              fit: BoxFit.cover,
                            )
                            : null,
                    color: AppColors.lightOrange.withAlpha(112),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () async {
                    _image = await ImagePickHelper.pickImageFromGallery();
                    setState(() {});
                  },
                  child: Container(
                    width: 20.w,
                    height: 20.w,
                    padding: EdgeInsets.all(3.r),
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(AppIcons.edit),
                  ),
                ),
              ),
            ],
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 10.w),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.instance.fullName,
              style: AppTextStyles.fontNotoSans14DarkBlackBold,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: _fullNameController,
              isEnabled: false,
              hintText: AppStrings.instance.fullNameHint,
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 15.w),
                child: SvgPicture.asset(
                  AppIcons.user,
                  width: 24.w,
                  height: 24.h,
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // ID Number Field
            Text(
              AppStrings.instance.idNumber,
              style: AppTextStyles.fontNotoSans14DarkBlackBold,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: _idNumberController,
              isEnabled: false,
              hintText: AppStrings.instance.idNumberHint,
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 15.w),
                child: SvgPicture.asset(AppIcons.id, width: 24.w, height: 24.h),
              ),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 16.h),

            // Mobile Number and Nationality in a Row
            Row(
              children: [
                // Mobile Number Field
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
                        isEnabled: false,
                        height: 54.h,
                        controller: _mobileController,
                        hintText: AppStrings.instance.mobileNumberHint,
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.h,
                            vertical: 15.w,
                          ),
                          child: SvgPicture.asset(
                            AppIcons.phone,
                            width: 24.w,
                            height: 24.h,
                          ),
                        ),
                        keyboardType: TextInputType.phone,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16.w),
                // Nationality Dropdown
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Replace 'Nationality' with

                      // Replace 'Gender' with
                      Text(
                        AppStrings.instance.nationality,
                        style: AppTextStyles.fontNotoSans14DarkBlackBold,
                      ),
                      SizedBox(height: 8.h),
                      CustomDropdownField<String>(
                        isEnabled: false,
                        value: _selectedNationality,
                        items: ['saudi', 'egyption'],
                        itemLabelBuilder: (sex) => sex,
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            setState(() {
                              _selectedSex = newValue;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Email Field
            Text(
              AppStrings.instance.email,
              style: AppTextStyles.fontNotoSans14DarkBlackBold,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: _emailController,
              hintText: AppStrings.instance.emailHint,
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 15.w),
                child: SvgPicture.asset(
                  AppIcons.email,
                  width: 24.w,
                  height: 24.h,
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ),

            SizedBox(height: 16.h),

            // Educational Qualification Field
            Text(
              AppStrings.instance.educationalQualification,
              style: AppTextStyles.fontNotoSans14DarkBlackBold,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: _educationController,
              hintText: "Bachelor's Degree in Engineering",
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 15.w),
                child: Icon(Icons.school, color: AppColors.darkBlack, size: 24),
              ),
            ),

            SizedBox(height: 16.h),

            // Birth Date and Sex in a Row
            Row(
              children: [
                // Birth Date Field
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
                        controller: _birthDateController,
                        isEnabled: false,
                        hintText: "4/5/1998",
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.h,
                            vertical: 15.w,
                          ),
                          child: Icon(
                            Icons.calendar_today,
                            color: AppColors.darkBlack,
                            size: 24,
                          ),
                        ),
                        readOnly: true,
                        onTap:
                            () => showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            ).then((value) {}),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16.w),
                // Sex Dropdown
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
                        value: _selectedSex,
                        items: ['Male', 'Female'],
                        itemLabelBuilder: (sex) => sex,
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            setState(() {
                              _selectedSex = newValue;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 32.h),

            // Update Button
            CustomButton(
              text: AppStrings.instance.updateAccount,
              gradientColors: AppColors.orangeGradient,
              onPressed: () async {
                await Future.delayed(Duration(seconds: 2));
                context.pushNamed(AppRoutes.home);
              },
            ),
          ],
        ),
      ),
    );
  }
}
