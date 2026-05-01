import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/alert_dialog.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/home/connect_list.dart';

class FollowCard extends StatelessWidget {
  const FollowCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(AppRoutes.editCustomerScreen),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
        decoration: BoxDecoration(
          color: AppColors.lightblue.withAlpha(30),
          borderRadius: BorderRadius.circular(25.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: infoRow(
                    iconPath: AppIcons.person,
                    text: "اسم العميل : محمد احمد السيد",
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.green,
                  ),
                  child: Icon(Icons.add, color: AppColors.white),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            infoRow(
              iconPath: AppIcons.addedBy,
              text: "اضيف بواسطة : عاصم متولي",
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
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: BoxDecoration(
                      color: AppColors.green,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(AppIcons.whatsapp),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "تم التواصل واتساب",
                    style: AppTextStyles.fontCairo12DarkBlueLight,
                  ),
                  Spacer(),
                  InkWell(
                    onTap:
                        () => CustomAlertDialog.show(
                          context: context,
                          customContent: ConnectList(),
                        ),
                    child: Text(
                      "عرض سجل المتابعة",
                      style: AppTextStyles.fontCairo12DarkBlueRegular.copyWith(
                        decoration: TextDecoration.underline,
                        decorationThickness: 0.5,
                        decorationColor: AppColors.darkBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
