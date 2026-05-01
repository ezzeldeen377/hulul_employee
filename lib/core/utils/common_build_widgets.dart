import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/view_full_image.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/edit_task/employee_details_tab_content.dart';

Widget buildTitle(String label, {bool isRequired = false}) {
  return RichText(
    text: TextSpan(
      text: label,
      style: AppTextStyles.fontCairo12TextGreyRegular,
      children: [
        if (isRequired)
          TextSpan(
            text: '*',
            style: AppTextStyles.fontCairo12TextGreyRegular.copyWith(
              color: AppColors.gradientOrangeDark,
            ),
          ),
      ],
    ),
  );
}

Widget buildEmployeeCard(
  BuildContext context,
  Employee employee, {
  bool isFirst = false,
}) {
  return Container(
    padding: EdgeInsets.all(10.r),
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.lighterGrey,
      borderRadius:
          isFirst
              ? BorderRadiusDirectional.only(
                topEnd: Radius.circular(25.r),
                topStart: Radius.circular(25.r),
                bottomEnd: Radius.circular(25.r),
                bottomStart: Radius.circular(25.r),
              )
              : BorderRadius.circular(25.r),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildTitle(AppStrings.instance.employeeImage),
        SizedBox(height: 10.h),
        GestureDetector(
          onTap: () {
            context.push(
              ViewFullImage(
                imageUrl: employee.imageUrl!,
                tag: employee.heroTag,
              ),
            );
          },
          child: Hero(
            tag: employee.heroTag!,
            child: Container(
              width: 80.w,
              height: 80.h,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColors.lightGreyBackground,
                borderRadius: BorderRadius.circular(10.r),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(employee.imageUrl!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        buildTitle(AppStrings.instance.employeeName),
        SizedBox(height: 10.h),
        CustomTextField(
          borderRadius: 10.r,
          initValue: employee.name,
          verticalContentPadding: 12.h,
          horizontalContentPadding: 10.w,
          textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
        ),
        SizedBox(height: 10.h),
        buildTitle(AppStrings.instance.employeeNumber),
        SizedBox(height: 10.h),
        CustomTextField(
          borderRadius: 10.r,
          initValue: employee.phone,
          verticalContentPadding: 12.h,
          horizontalContentPadding: 10.w,
          textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
        ),
      ],
    ),
  );
}

Widget buildRowDetails({
  required String emoji,
  required String label,
  required String amount,
  String currency = "ريال",
}) {
  return Row(
    children: [
      Text(emoji, style: TextStyle(fontSize: 16.h)),
      SizedBox(width: 10.w),
      Text(label, style: AppTextStyles.fontCairo12SemiBlackMedium),
      Spacer(),
      RichText(
        text: TextSpan(
          text: amount,
          style: AppTextStyles.fontCairo16BlackSemiBold,
          children: [
            TextSpan(
              text: " $currency",
              style: AppTextStyles.fontCairo12SemiBlackRegular,
            ),
          ],
        ),
      ),
    ],
  );
}

Widget buildAttendanceTimeRow({required String label, required String time}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: AppTextStyles.fontCairo12SemiBlackRegular),
      Text(time, style: AppTextStyles.fontCairo12SemiBlackSemiBold),
    ],
  );
}

Future<T?> showCustomBottomSheet<T>({
  required BuildContext context,
  required Widget child,
  double heightRatio = 0.8,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    enableDrag: true,
    showDragHandle: true,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * heightRatio,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(50.r),
        topRight: Radius.circular(50.r),
      ),
    ),
    backgroundColor: AppColors.white,
    builder: (_) => child,
  );
}

Widget buildEmptyEmployeeCard(Employee employee, {bool isFirst = true}) {
  return Container(
    padding: EdgeInsets.all(10.r),
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(10.r),
    ),

    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          clipBehavior: Clip.antiAlias,
          child: CachedNetworkImage(
            imageUrl: employee.imageUrl!,
            width: 29.w,
            height: 46.h,
            fit: BoxFit.fitHeight,
            placeholder:
                (context, url) => const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryOrange,
                    strokeWidth: 2,
                  ),
                ),
            errorWidget:
                (context, url, error) =>
                    const Icon(Icons.error, color: Colors.red),
          ),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                employee.name ?? '',
                style: AppTextStyles.fontCairo14DarkBlueMedium,
              ),
              SizedBox(height: 10.h),
              Text(
                employee.phone ?? '',
                style: AppTextStyles.fontCairo14DarkBlueMedium,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget infoRow({required String iconPath, required String text}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SvgPicture.asset(iconPath, width: 18.w, height: 18.h),
      SizedBox(width: 5.w),
      Expanded(
        child: Text(text, style: AppTextStyles.fontCairo12DarkBlueRegular),
      ),
    ],
  );
}

Future<DateTime?> showThemedDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) {
  return showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primaryOrange,
            onPrimary: AppColors.white,
            onSurface: AppColors.deepGreyBlue,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryOrange,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
            ),
          ),
        ),
        child: child!,
      );
    },
  );
}

Future<TimeOfDay?> showThemedTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
}) {
  return showTimePicker(
    context: context,
    initialTime: initialTime,
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primaryOrange,
            onPrimary: AppColors.white,
            onSurface: AppColors.deepGreyBlue,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryOrange,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
            ),
          ),
        ),
        child: child!,
      );
    },
  );
}
