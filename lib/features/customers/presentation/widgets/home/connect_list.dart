import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/home/contact_card.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/contracts/contracts_body.dart';

class ConnectList extends StatelessWidget {
  const ConnectList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 20,horizontal: 15.h),
      child: Column(
        children: [
          Text("سجل المتابعة", style: AppTextStyles.fontCairo18DarkBlueMedium),
          SizedBox(height: 16.h),
          ContactCard(
            employeeName: "سيد حسين",
            contactMethod: "بواسطة الواتساب",
            dateTimeText: "24/2/20245 - 06:30 م",
            contactIconPath: AppIcons.whatsapp,
          ),
          SizedBox(height:  32.h),
             ContactCard(
            employeeName: "سيد حسين",
            contactMethod: "بواسطة الجوال",
            dateTimeText: "24/2/20245 - 06:30 م",
            contactIconPath: AppIcons.call,
          ),
          SizedBox(height:  32.h),
          ContactCard(
            employeeName: "سيد حسين",
            contactMethod: "بواسطة الواتساب",
            dateTimeText: "24/2/20245 - 06:30 م",
            contactIconPath: AppIcons.whatsapp,
          ),
          SizedBox(height:  32.h),
             ContactCard(
            employeeName: "سيد حسين",
            contactMethod: "بواسطة الجوال",
            dateTimeText: "24/2/20245 - 06:30 م",
            contactIconPath: AppIcons.call,
          ),
         
        ],
      ),
    );
  }
}
