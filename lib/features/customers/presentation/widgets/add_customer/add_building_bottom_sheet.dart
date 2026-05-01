import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hulul_employee/core/common/screen/select_location_screen.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/custom_rounded_button.dart';

class AddBuildingBottomSheet extends StatefulWidget {
  const AddBuildingBottomSheet({super.key});

  @override
  State<AddBuildingBottomSheet> createState() => _AddBuildingBottomSheetState();
}

class _AddBuildingBottomSheetState extends State<AddBuildingBottomSheet> {
  LatLng? _selectedLocation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 27.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "اضافة مبنى",
              style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                color: Colors.black,
                fontSize: 18.h,
              ),
              textAlign: TextAlign.center,
            ),
            buildTitle("نوع المبنى", isRequired: true),
            SizedBox(height: 10.h),
            CustomTextField(
              borderRadius: 10.r,
              filledColor: AppColors.lighterGrey,
              hintText: "اكتب انوع المبنى",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              hintStyle: AppTextStyles.fontCairo14GreyRegular,
            ),
            SizedBox(height: 16.h),
            buildTitle("عدد المباني"),
            SizedBox(height: 10.h),
            CustomTextField(
              borderRadius: 10.r,
              filledColor: AppColors.lighterGrey,
              hintText: "ادخل عدد المباني",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              hintStyle: AppTextStyles.fontCairo14GreyRegular,
            ),
            SizedBox(height: 16.h),
            buildTitle("عدد الوحدات"),
            SizedBox(height: 10.h),
            CustomTextField(
              borderRadius: 10.r,
              filledColor: AppColors.lighterGrey,
              hintText: "ادخل عدد الوحدات",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              hintStyle: AppTextStyles.fontCairo14GreyRegular,
            ),
            SizedBox(height: 16.h),
            buildTitle("العنوان"),
            SizedBox(height: 10.h),

            /// Map selection or show selected location
            Container(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              decoration: BoxDecoration(
                color: AppColors.lighterGrey,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(10.r),
                onTap: () async {
                  final result = await context.push(SelectLocationScreen());
                  if (result != null && result is LatLng) {
                    setState(() {
                      _selectedLocation = result;
                    });
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 32.h,
                      color: AppColors.grey,
                    ),
                    SizedBox(height: 8.h),
                    _selectedLocation == null
                        ? Text(
                            "اختر الموقع من الخريطة",
                            style: AppTextStyles.fontCairo14GreyRegular,
                          )
                        : Column(
                            children: [
                              Text(
                                "تم اختيار الموقع:",
                                style: AppTextStyles.fontCairo14GreyRegular,
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "خط العرض: ${_selectedLocation!.latitude.toStringAsFixed(5)}",
                                style: AppTextStyles.fontCairo14GreyRegular,
                              ),
                              Text(
                                "خط الطول: ${_selectedLocation!.longitude.toStringAsFixed(5)}",
                                style: AppTextStyles.fontCairo14GreyRegular,
                              ),
                            ],
                          ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10.h),
            CustomTextField(
              borderRadius: 10.r,
              filledColor: AppColors.lighterGrey,
              hintText: "ادخل العنوان",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              hintStyle: AppTextStyles.fontCairo14GreyRegular,
            ),
            SizedBox(height: 16.h),
            buildTitle("انتهاء عقد الصيانة", isRequired: true),
            SizedBox(height: 10.h),
            CustomTextField(
              borderRadius: 10.r,
              filledColor: AppColors.lighterGrey,
              hintText: "ادخل وقت انتهاء الصيانة",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              hintStyle: AppTextStyles.fontCairo14GreyRegular,
            ),
            SizedBox(height: 16.h),
            buildTitle("ملاحظة"),
            SizedBox(height: 10.h),
            CustomTextField(
              borderRadius: 10.r,
              filledColor: AppColors.lighterGrey,
              hintText: "اضف ملاحظة",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              hintStyle: AppTextStyles.fontCairo14GreyRegular,
            ),
            SizedBox(height: 16.h),
            CustomRoundedButton(
              title: "اضافة مبنى",
              onTap: () {
                context.pop("building");
              },
              textStyle: AppTextStyles.fontCairo18WhiteRegular,
              backgroundColor: AppColors.gradientOrangeDark,
              textColor: AppColors.white,
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}
