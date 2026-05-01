import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_menu.dart';

class SelectCustomerWidget extends StatelessWidget {
  const SelectCustomerWidget({super.key, required this.controller});
  final TextEditingController controller ;
  @override
  Widget build(BuildContext context) {
    final List<String> clients = ["عميل 1", "عميل 2", "عميل 3"];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(25.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          buildTitle("اختر العميل المقترح", isRequired: true),
          SizedBox(height: 10.h),
          CustomDropdownMenu(
            textEditingController: controller,
            items: clients,backgroundColor: AppColors.white,horizontalPadding: 25,
            hint: "اختر العميل",
            itemToString: (p0) => p0,
          ),
        ],
      ),
    );
  }
}
