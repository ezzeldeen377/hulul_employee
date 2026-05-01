import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';

class OfferPriceCard extends StatelessWidget {
  const OfferPriceCard({super.key, this.haveOffer = true});
  final bool haveOffer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color:
            haveOffer
                ? AppColors.menuItemBackground.withAlpha(38)
                : Color(0xffD5D5D5).withAlpha(38),
        borderRadius: BorderRadius.circular(25.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          infoRow(
            iconPath: AppIcons.person,
            text: "اسم العميل : محمد احمد السيد",
          ),
          SizedBox(height: 10.h),
          if (haveOffer)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "عرض العقد",
                  style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                    color: AppColors.menuItemBackground,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.menuItemBackground,
                  ),
                ),
                Text(
                  "عرض السعر",
                  style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                    color: AppColors.menuItemBackground,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.menuItemBackground,
                  ),
                ),
              ],
            )
          else
            Align(
              alignment: AlignmentDirectional.bottomEnd,
              child: TextButton(
                onPressed: () {
                  context.pushNamed(AppRoutes.giveOfferPriceScreen);
                },
                child: Text(
                  "+ تقديم عرض سعر جديد",
                  style: AppTextStyles.fontCairo12GreyBold.copyWith(
                    color: AppColors.green,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
