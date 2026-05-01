import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/menu_item.dart';

class MenuBottomSheet extends StatelessWidget {
   MenuBottomSheet({super.key});
  final itemsList =  [
    {'icon': AppImages.resourcesContract, 'title': AppStrings.instance.resourcesContract},
    {'icon': AppImages.carContract, 'title': AppStrings.instance.carContract},
    {'icon': AppImages.moneyContract, 'title': AppStrings.instance.moneyContract},

    {'icon': AppImages.leaveBalance, 'title': AppStrings.instance.leaveBalance},
    {'icon': AppImages.leaveRequest, 'title': AppStrings.instance.leaveRequest},

    {'icon': AppImages.bounsDetuction, 'title': AppStrings.instance.bounsDetuction},
    {'icon': AppImages.salary, 'title': AppStrings.instance.salary},
    {'icon': AppImages.advances, 'title': AppStrings.instance.advances},
    {'icon': AppImages.attendance, 'title': AppStrings.instance.attendance},
    {'icon': AppImages.workingTime, 'title': AppStrings.instance.workingTime},
    {'icon': AppImages.medicalInsurance, 'title': AppStrings.instance.medicalInsurance},
    {'icon': AppImages.addRequest, 'title': AppStrings.instance.addRequest},
    {'icon': AppImages.contracts, 'title': AppStrings.instance.contracts},
    {'icon': AppImages.officialDocuments, 'title': AppStrings.instance.officialDocuments},
    {'icon': AppImages.myCv, 'title': AppStrings.instance.myCv},
    {'icon': AppImages.bankAccount, 'title': "الحساب البنكي"},
    {'icon': AppImages.certification, 'title': "الشهادات"},
  ];
 @override
Widget build(BuildContext context) {
  return SingleChildScrollView(
    padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 5.h),
    child: Column(
      children: [
        Text(
          AppStrings.instance.allFields,
          style: AppTextStyles.fontCairo12WhiteMedium
              .copyWith(color: Colors.black, fontSize: 18.h),
        ),
        SizedBox(height: 10.h),
        GridView.builder(
          shrinkWrap: true,            // important to wrap content height
          physics: NeverScrollableScrollPhysics(), // disable GridView own scrolling
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 100.w / 120.h,
            crossAxisSpacing: 22.w,
            mainAxisSpacing: 18.h,
          ),
          itemCount: itemsList.length,
          itemBuilder: (context, index) => MenuItem(
            icon: itemsList[index]['icon']!,
            title: itemsList[index]['title']!,  
            index: index,        ),
        ),
      ],
    ),
  );
}

}
