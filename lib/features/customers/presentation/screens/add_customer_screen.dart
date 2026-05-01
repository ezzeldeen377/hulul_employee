import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/add_customer/add_building_bottom_sheet.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/custom_rounded_button.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_category_button.dart';

class AddCustomerScreen extends StatefulWidget {
   const AddCustomerScreen({super.key});

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final List<String> items = const ["مشترك", "غير مشترك", "مشترك مؤقت"];

  List<String> buildings=[];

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
                    "انشاء عميل محتمل",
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
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular,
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
                              hintText: "ادخل اسم الشركة",
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular,
                            ),
                            SizedBox(height: 16.h),
                            buildTitle("رقم العميل", isRequired: true),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              borderRadius: 10.r,
                              hintText: "اكتب رقم العميل",
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular,
                            ),
                            SizedBox(height: 16.h),
                            buildTitle("البريد الالكتروني", isRequired: true),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              borderRadius: 10.r,
                              hintText: "اكتب بريدك الالكتروني",
                              verticalContentPadding: 12.h,
                              horizontalContentPadding: 10.w,
                              textStyle:
                                  AppTextStyles.fontCairo14DeepGreyBlueRegular,
                              hintStyle: AppTextStyles.fontCairo14GreyRegular,
                            ),
                            SizedBox(height: 16.h),
                           ListView.separated(
                            padding: EdgeInsets.zero,
                            separatorBuilder: (context, index) => SizedBox(height: 10.h),
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: buildings.length,
                            itemBuilder: (context, index) =>  Container(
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
                                  )
                                ],
                              ),
                            )
                           
                           ),
                            SizedBox(height: 16.h),
                            CustomCategoryButton(
                              onTap: () async {
                                final result =
                                    await showCustomBottomSheet<String>(
                                      context: context,
                                      child: AddBuildingBottomSheet(),
                                      heightRatio: 0.9,
                                    );

                                if (result != null) {
                                  setState(() {
                                    buildings.add(result);
                                  });
                                }

                              },
                              title: "اضافة مبنى",
                              iconPath: AppIcons.building,
                              backgroundColor: Color(0xFFECECEC),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: AppColors.white,
        child: CustomRoundedButton(
          title: "حفظ",
          onTap: () {
            context.pop();
            InAppNotification.showTopNotification(context,InAppNotification.successStyle("تم اضافة العميل بنجاح"));
          },
          textStyle: AppTextStyles.fontCairo18WhiteRegular,
          backgroundColor: AppColors.gradientOrangeDark,
          textColor: AppColors.white,
        ),
      ),
    );
  }
}
