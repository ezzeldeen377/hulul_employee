import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/home/custom_list_view.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/home/customer_card.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/home/offer_price_card.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/waiting_tasks_screen.dart';

class CustomersHome extends StatelessWidget {
  const CustomersHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "قائمة العملا",
                  style: AppTextStyles.fontCairo16DarkBlueBold,
                ),

                Spacer(),
                TextButton(
                  onPressed:
                      () =>context.pushNamed(AppRoutes.customerListScreen),
                  child: Text(
                    "عرض الكل",
                    style: AppTextStyles.fontCairo14GreyRegular.copyWith(
                      color: AppColors.greenSuccess,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomListView(
              buttonTitle: "+ اضافة عميل جديد",
              itemCount: 3,
              onButtonTap: () {
                context.pushNamed(AppRoutes.addCustomerScreen);
              },
              itemBuilder: (context, index) {
                return CustomerCard();
              },
            ),
            SizedBox(height: 10.h),
            TextButton(onPressed: (){
              context.pushNamed(AppRoutes.follow);
            }, child: Text("المتابعة",style: AppTextStyles.fontCairo14GreyRegular.copyWith(color: AppColors.greenSuccess),),),
            SizedBox(height: 10.h),

            Row(
              children: [
                Text(
                  "عروض الاسعار",
                  style: AppTextStyles.fontCairo16DarkBlueBold,
                ),

                Spacer(),
                TextButton(
                  onPressed:
                      () => context.pushNamed(AppRoutes.priceOfferListScreen),
                  child: Text(
                    "عرض الكل",
                    style: AppTextStyles.fontCairo14GreyRegular.copyWith(
                      color: AppColors.greenSuccess,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomListView(
              buttonTitle: "+ اضافة عرض سعر جديد",
              itemCount: 3,
              onButtonTap: () {
                context.pushNamed(AppRoutes.giveOfferPriceScreen);
              },
              itemBuilder: (context, index) {
                return OfferPriceCard();
              },
            ),
            SizedBox(height: 110.h),
          ],
        ),
      ),
    );
  }
}
