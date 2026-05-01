import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=> context.pushNamed(AppRoutes.editCustomerScreen),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
        decoration: BoxDecoration(
          color: AppColors.lightblue.withAlpha(30),
          borderRadius: BorderRadius.circular(25.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            infoRow(
              iconPath: AppIcons.person,
              text: "اسم العميل : محمد احمد السيد",
            ),
            SizedBox(height: 10.h),
            infoRow(
              iconPath: AppIcons.phoneColored,
              text: "رقم الهاتف : 5555598422",
            ),
            SizedBox(height: 10.h),
            infoRow(
              iconPath: AppIcons.locationColored,
              text: "العنوان : شارع الاحمدي - مكة - السعودية",
            ),
          ],
        ),
      ),
    );
  }

  
}
