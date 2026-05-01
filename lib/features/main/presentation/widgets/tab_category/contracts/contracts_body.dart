
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/contract_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/contracts/contract_item.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_category_button.dart';

class ContractsBody extends StatelessWidget {
  const ContractsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      padding: EdgeInsets.all(20.r),
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        children: [
          ContractItem(
            contract: ContractModel(
              title: "عقد عمل الشركة",
              imageUrl:
                  "https://t3.ftcdn.net/jpg/00/67/42/52/360_F_67425246_VWKIq4kReTrEmZC0nC3X4HpAQHgvMQMi.jpg",
            ),
          ),
          SizedBox(height: 16.h),
          CustomCategoryButton(onTap: (){}, title:  " ارفاق عقد عمل قوى ", iconPath: AppIcons.doucment)
        ],
      ),
    );
  }
}



