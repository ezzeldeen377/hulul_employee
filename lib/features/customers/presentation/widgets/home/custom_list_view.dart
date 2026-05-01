import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/custom_rounded_button.dart';

class CustomListView extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final String buttonTitle;
  final VoidCallback onButtonTap;

  const CustomListView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.buttonTitle,
    required this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => SizedBox(height: 10.h),
          itemCount: itemCount,
          shrinkWrap: true,
          itemBuilder: itemBuilder,
          padding: EdgeInsets.zero,
        ),
        SizedBox(height: 10.h),
        IntrinsicWidth(child: CustomRoundedButton(title: "+ إضافة عميل جديد", onTap: onButtonTap)),
      ],
    );
  }
}
