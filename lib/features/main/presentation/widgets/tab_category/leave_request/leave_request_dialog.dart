import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/utils/image_pick_helper.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class LeaveRequestDialog extends StatefulWidget {
  const LeaveRequestDialog({
    super.key,
    required this.title,
    required this.index,
  });

  final String title;
  final int index;

  @override
  State<LeaveRequestDialog> createState() => _LeaveRequestDialogState();
}

class _LeaveRequestDialogState extends State<LeaveRequestDialog> {
  XFile? image;
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "طلب ${widget.title}",
            textAlign: TextAlign.center,
            style: AppTextStyles.fontCairo18DarkBlueMedium,
          ),
          SizedBox(height: 20.h),
          buildTitle("المدة المحددة", isRequired: true),
          SizedBox(height: 10.h),
          Row(
            spacing: 10.w,
            children: [
              Expanded(
                child: CustomTextField(
                  controller: startTimeController,
                  borderRadius: 10.r,
                  prefixIcon: SvgPicture.asset(
                    AppIcons.calenderFilled,
                    colorFilter: ColorFilter.mode(
                      AppColors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  filledColor: Color(0xffF5F5F5),
                  hintText: "من",
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular
                      .copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.deepGreyBlue,
                      ),
                  readOnly: true,
                  onTap: () async {
                    final selectedDate = await showThemedDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );

                    if (selectedDate == null) return;

                    // Format the date and set it in the controller
                    startTimeController.text = DateFormat(
                      'dd/MM/yyyy',
                    ).format(selectedDate);
                  },
                ),
              ),
              Expanded(
                child: CustomTextField(
                  controller: endTimeController,
                  prefixIcon: SvgPicture.asset(
                    AppIcons.calenderFilled,
                    colorFilter: ColorFilter.mode(
                      AppColors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  filledColor: Color(0xffF5F5F5),
                  borderRadius: 10.r,
                  hintText: "الي",
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular
                      .copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.deepGreyBlue,
                      ),
                  readOnly: true,
                  onTap: () async {
                    final selectedDate = await showThemedDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );

                    if (selectedDate == null) return;

                    // Format the date and set it in the controller
                    endTimeController.text = DateFormat(
                      'dd/MM/yyyy',
                    ).format(selectedDate);
                  },
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),
          if (widget.index == 0)
            SizedBox(
              height: 86.h,
              width: double.infinity,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (image != null)
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Image Container
                          Container(
                            width: 60.w,
                            height: 86.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              image: DecorationImage(
                                image: FileImage(File(image!.path)),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // Edit Icon Overlaid Inside the Image
                          PositionedDirectional(
                            top: -5.r,
                            end: -5.r,
                            child: GestureDetector(
                              onTap: () {
                                showCustomContractDialog(context);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      spreadRadius: 1,
                                      blurRadius: 3,
                                      offset: Offset(0, -2),
                                    ),
                                  ],
                                ),
                                padding: EdgeInsets.all(4.r),
                                child: Icon(
                                  Icons.edit,
                                  size: 18.sp,
                                  color: AppColors.gradientOrangeDark,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    if (image == null) ...[
                      DottedBorder(
                        radius: Radius.circular(7.r),
                        borderType: BorderType.RRect,
                        color: AppColors.greenSuccess,
                        strokeWidth: 0.5,
                        padding: EdgeInsets.zero,
                        borderPadding: EdgeInsets.zero,
                        dashPattern: const [5, 2],
                        child: GestureDetector(
                          onTap: () async {
                            final newImage =
                                await ImagePickHelper.pickImageFromGallery();
                            if (newImage != null) {
                              setState(() {
                                image = newImage;
                              });
                            }
                          },
                          child: Container(
                            width: 50.w,
                            height: 50.h,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: AppColors.lightGreyBackground,
                              borderRadius: BorderRadius.circular(7.r),
                            ),
                            child: Icon(Icons.add, color: AppColors.deepBlack),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        "اضافة صور/ملف الروشتة الطبية",
                        style: AppTextStyles.fontCairo16DarkBlueMedium,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          SizedBox(height: 20.h),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12.5.h),
                backgroundColor: AppColors.gradientOrangeDark,
                disabledBackgroundColor: AppColors.gradientOrangeDark.withAlpha(
                  100,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ),
              onPressed:
                  image == null&&widget.index==0
                      ? null
                      : () {
                        InAppNotification.showTopNotification(
                          context,
                          InAppNotification.successStyle("تم ارسال طلبك بنجاح"),
                        );
                        context.pop();
                      },
              child: Text(
                " ارسال الطلب",
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showCustomContractDialog(BuildContext context) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: AppColors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(image!.path), // Display current image
                  fit: BoxFit.fill,
                  width: 345.w,
                  height: 592.h,
                ),
              ),
              SizedBox(height: 22.h),
              ElevatedButton.icon(
                onPressed: () async {
                  final newImage = await ImagePickHelper.pickImageFromGallery();
                  if (newImage != null) {
                    // Update the parent widget's image
                    setState(() {
                      image = newImage;
                    });
                    Navigator.pop(dialogContext); // Close the dialog
                  }
                },
                icon: SvgPicture.asset(AppIcons.uploadImage),
                label: Text(
                  "رفع صورة أخرى",
                  style: AppTextStyles.fontCairo14DBlackSemiBold.copyWith(
                    color: AppColors.gradientOrangeDark,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
