
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/view_full_image.dart';

class ClientDetailsTabContent extends StatefulWidget {
  const ClientDetailsTabContent({super.key, });

  @override
  State<ClientDetailsTabContent> createState() =>
      _ClientDetailsTabContentState();
}

class _ClientDetailsTabContentState extends State<ClientDetailsTabContent> {
  String imageUrl =
      'https://gratisography.com/wp-content/uploads/2024/11/gratisography-augmented-reality-800x525.jpg';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.lighterGrey,
      borderRadius: BorderRadiusDirectional.only(
        topEnd: Radius.circular(25.r),
        topStart: Radius.circular(0 ),
        bottomEnd: Radius.circular(25.r),
        bottomStart: Radius.circular(25.r),
      ),
    ),
      padding: EdgeInsets.all(10.0.r),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle(AppStrings.instance.clientImage),
            SizedBox(height: 10.h),
        
            GestureDetector(
              onTap: () {
                    context.push(
                      ViewFullImage(
                        imageUrl: imageUrl,
                        tag: imageUrl,
                      ),
                    );
                  },
              child: Hero(
                tag: imageUrl,
                child: Container(
                  width: 80.w,
                  height: 80.h,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.lightGreyBackground,
                    borderRadius: BorderRadius.circular(10.r),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            buildTitle(AppStrings.instance.clientName),
            SizedBox(height: 10.h),
            CustomTextField(
              borderRadius: 10.r,
              initValue: "محمد احمد السيد",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              
              
            ),
            SizedBox(height: 10.h),
            buildTitle(AppStrings.instance.clientNumber),
            SizedBox(height: 10.h),
              CustomTextField(
              borderRadius: 10.r,
              initValue: "5555598422",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              
              
            ),
            SizedBox(height: 10.h),
            buildTitle(AppStrings.instance.address),
            SizedBox(height: 10.h),
             CustomTextField(
              borderRadius: 10.r,
              initValue: " 3438 الدائري الشمالي- الرياض - السعوديه",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              
              
            ),
            SizedBox(height: 10.h),
            buildTitle(AppStrings.instance.location),
            SizedBox(height: 10.h),
               CustomTextField(
              borderRadius: 10.r,
              initValue: " 3438 الدائري الشمالي- الرياض - السعوديه",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular.copyWith(color: AppColors.blue),
              
              
            ),
          ],
        ),
      ),
    );
  }

 
}
