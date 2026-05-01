import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/common/models/drop_down_item.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_overlay.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/custom_rounded_button.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/home/customer_card.dart';

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({super.key});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  List<DropdownItem> dropDownItems = [
    DropdownItem(title: "الكل"),
    DropdownItem(title: "عملاء جدد"),
    DropdownItem(title: "عملاء مرسل عرض سعر"),
    DropdownItem(title: "عملاء تم التعاقد معهم"),
  ];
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
                    "قائمة العملا",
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
                padding: EdgeInsets.only(right: 16.r, left: 16.r, top: 20.h),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.r),
                    topRight: Radius.circular(50.r),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CustomRoundedButton(
                          title: "+ إضافة عميل جديد",
                          onTap: () {
                                         context.pushNamed(AppRoutes.addCustomerScreen);

                          },
                        ),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.background,

                            shape: BoxShape.circle,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 10.h,
                          ),
                          child: SvgPicture.asset(AppIcons.search),
                        ),
                        SizedBox(width: 10.w),
                        CustomTimeDropdown(
                          clearSelectionItem: dropDownItems.first,
                          focusBackgroundColor: AppColors.green,
                          onChanged: (vlaue) {},
                          dropdownWidth: 200.w,
                          initialSelectedItem: dropDownItems.first,

                          items: dropDownItems,
                          child: SvgPicture.asset(AppIcons.filter),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: 20,
                        itemBuilder: (context, index) {
                          return CustomerCard();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
