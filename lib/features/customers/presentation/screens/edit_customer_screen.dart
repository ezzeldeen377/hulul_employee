import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/custom_rounded_button.dart';
import 'package:hulul_employee/features/main/data/models/contract_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/contracts/contract_item.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_category_button.dart';

class EditCustomerScreen extends StatelessWidget {
  const EditCustomerScreen({super.key});
  final List<String> items = const ["مشترك", "غير مشترك", "مشترك مؤقت"];
  final bool havePriceOffer=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: AppColors.deepBlue),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            // Header with title and back button
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
              child: Row(
                children: [
                  Text(
                    "تعديل صفحة العميل",
                    style: AppTextStyles.fontCairo16WhiteBold,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 1),
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(
                  right: 16.r,
                  left: 16.r,
                  top: 20.h,
                  bottom: 20.h,
                ),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.r),
                    topRight: Radius.circular(50.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            buildTitle("اسم العميل", isRequired: true),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              borderRadius: 10.r,
                              hintText: "ادخل اسم العميل",
                              initValue: " محمد احمد السيد ",
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular
                                  .copyWith(color: AppColors.deepGreyBlue),
                            ),
                            SizedBox(height: 16.h),
                            buildTitle("النوع"),
                            SizedBox(height: 10.h),
                            CustomDropdownMenu(
                              backgroundColor: AppColors.white,
                              horizontalPadding: 26,
                              items: items,
                              hint: "اختر نوع",
                              itemToString: (item) => item,
                            ),
                            SizedBox(height: 16.h),
                            buildTitle("اسم الشركة"),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              borderRadius: 10.r,
                              hintText: "ادخل اسم العميل",
                              initValue: "البراق",
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular
                                  .copyWith(color: AppColors.deepGreyBlue),
                            ),
                            SizedBox(height: 16.h),
                            buildTitle("رقم العميل", isRequired: true),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              borderRadius: 10.r,
                              hintText: "ادخل اسم العميل",
                              initValue: "5555598422",
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular
                                  .copyWith(color: AppColors.deepGreyBlue),
                            ),
                            SizedBox(height: 16.h),
                            buildTitle("البريد الالكتروني", isRequired: true),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              borderRadius: 10.r,
                              hintText: "ادخل اسم العميل",
                              initValue: "lksjk@@gmsil.com ",
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular
                                  .copyWith(color: AppColors.deepGreyBlue),
                            ),
                            SizedBox(height: 16.h),
                            Container(
                              padding: EdgeInsets.all(19.r),
                              decoration: BoxDecoration(
                                color: AppColors.lighterBlue.withAlpha(27),
                                borderRadius: BorderRadius.circular(50.r),
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(AppIcons.building),
                                  SizedBox(width: 4.w),
                                  Text(
                                    "مبنى ج",
                                    style: AppTextStyles.fontCairo16BlackBold
                                        .copyWith(
                                          color: AppColors.menuItemBackground,
                                        ),
                                  ),
                                  Spacer(),
                                  Text(
                                    "عرض التفاصيل",
                                    style: AppTextStyles.fontCairo14GreyMedium
                                        .copyWith(
                                          color: AppColors.green,
                                          decoration: TextDecoration.underline,
                                          decorationColor: AppColors.green,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      ContractItem(
                        contract: 
                           ContractModel(
                            title: "عرض سعر",
                            imageUrl:
                                "https://t3.ftcdn.net/jpg/00/67/42/52/360_F_67425246_VWKIq4kReTrEmZC0nC3X4HpAQHgvMQMi.jpg",
                          ),
                        
                      ),
                      SizedBox(height: 16.h),
                      ContractItem(
                        contract: 
                           ContractModel(
                            title: "عرض سعر",
                            imageUrl:
                                "https://t3.ftcdn.net/jpg/00/67/42/52/360_F_67425246_VWKIq4kReTrEmZC0nC3X4HpAQHgvMQMi.jpg",
                          ),
                        
                      ),
                      SizedBox(height: 16.h),
                      CustomCategoryButton(
                        title:"تعديل بيانات العميل" ,
                        onTap: (){},
                        iconPath: AppIcons.editPen,
                       
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:havePriceOffer? null:BottomAppBar(
        color: AppColors.white,
        child: CustomRoundedButton(
          title: "حفظ",
          onTap: () {},
          textStyle: AppTextStyles.fontCairo18WhiteRegular,
          backgroundColor: AppColors.gradientOrangeDark,
          textColor: AppColors.white,
        ),
      ),
    );
  }
}
