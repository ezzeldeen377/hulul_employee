import 'dart:math' as math;
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';

class CustomExpansionWidget extends StatelessWidget {
  final bool initiallyExpanded;
  final Widget title;
  final Widget content;
  final double? contentBorderRadius;

  const CustomExpansionWidget({
    super.key,
    required this.initiallyExpanded,
    required this.title,
    required this.content,
    this.contentBorderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionWidget(
      initiallyExpanded: initiallyExpanded,
      titleBuilder: (
        double animationValue,
        _,
        bool isExpanded,
        toggleFunction,
      ) {
        return InkWell(
          onTap: () => toggleFunction(animated: true),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(contentBorderRadius?.r??0),
                topRight: Radius.circular(contentBorderRadius?.r??0),
                bottomLeft: Radius.circular(isExpanded ? 0 : contentBorderRadius?.r??0),
                bottomRight: Radius.circular(isExpanded? 0 : contentBorderRadius?.r??0),
              ),
            ),
            padding: const EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: title),
                Transform.rotate(
                  angle: math.pi * animationValue,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 30,
                  ),
                ),
              ],
            ),
          ),
        );
      },
      content: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.background,

          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(contentBorderRadius?.r??0),bottomRight: Radius.circular(contentBorderRadius?.r??0))
        ),
        padding:  EdgeInsets.only(
          right: 20.w,
          left: 20.w,
          bottom: 20.h,
        ),
        child: content,
      ),
    );
  }
}
