import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bouns_detuction/bouns_list.dart';
import 'package:intl/intl.dart';

class BounsDetuctionItem extends StatelessWidget {
  const BounsDetuctionItem({super.key, required this.bounsDetuction});
  final BounsDetuctionModel bounsDetuction ;
  @override
  Widget build(BuildContext context) {
    return Container(
          margin: EdgeInsets.symmetric(vertical: 8.h,horizontal: 10.w),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          decoration: BoxDecoration(
            gradient: bounsDetuction.isBouns?AppColors.bounsGradient:AppColors.detuctionGradient,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: AppColors.white,
              width: 3.w,
            ),
          ),
          child: Column(
            children: [
              Text("💸",style: TextStyle(fontSize: 26.h)),
              RichText(text: TextSpan(
                text: (bounsDetuction.isBouns?"+":"-")+bounsDetuction.amount ,
                style: AppTextStyles.fontCairo12WhiteBold,
                children: [
                  TextSpan(text: " ريال",style: AppTextStyles.fontCairo12WhiteRegular,)
                ]
    
    
              )),
              SizedBox(height: 6.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(bounsDetuction.title,style: AppTextStyles.fontCairo14DarkWhiteMedium,),
                  Text(DateFormat("dd-MM-yyyy").format(bounsDetuction.date), style: AppTextStyles.fontCairo12WhiteMedium,),
                ]
              )
    
            ],
          ),
        );
  }
}