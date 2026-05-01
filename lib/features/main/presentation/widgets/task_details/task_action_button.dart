import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:slide_to_act/slide_to_act.dart';
class TaskActionButton extends StatelessWidget {
  final TaskStatus status;
  final bool isStarted;
  final String elapsedTime;
  final Future<dynamic>? Function()? onSubmit;

  const TaskActionButton({
    super.key,
    required this.status,
    required this.isStarted,
    required this.elapsedTime,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: SlideAction(
        sliderButtonIconPadding: 10.r,
        outerColor: status.color,
        sliderButtonIconSize: 10.r,
        sliderButtonIcon: Icon(
          status.iconButton,
          color: status.color,
        ),
        sliderRotate: false,
        sliderButtonYOffset: 0, // optional: apply offset if needed
        textColor: AppColors.white,
        alignment:Alignment.center,
        onSubmit: onSubmit,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: isRTL
              ? _buildContentReversed() // Arabic layout
              : _buildContentNormal(),   // English layout
        ),
      ),
    );
  }

  List<Widget> _buildContentNormal() {
    return [
      SizedBox(width: 10.w),
      Text(
        status.buttonText,
        style: AppTextStyles.fontCairo18WhiteRegular,
      ),
      SizedBox(width: 20.w),
      if (isStarted)
        Text(
          elapsedTime,
          style: AppTextStyles.fontCairo18WhiteRegular,
        ),
    ];
  }

  List<Widget> _buildContentReversed() {
    return [
        Text(
        status.buttonText,
        style: AppTextStyles.fontCairo18WhiteRegular,
      ),
            SizedBox(width: 20.w),

      if (isStarted)
        Text(
          elapsedTime,
          style: AppTextStyles.fontCairo18WhiteRegular,
        ),
      SizedBox(width: 10.w),
    
    ];
  }
}
