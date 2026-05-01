import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';

class OfferStepIndicator extends StatelessWidget {
  final int currentStep;
  final List<String> steps;

  const OfferStepIndicator({
    super.key,
    required this.currentStep,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.h,
      child: Row(
        children: List.generate(steps.length * 2 - 1, (i) {
          if (i.isEven) {
            // Circle Step
            int index = i ~/ 2;
            final bool isPast = index < currentStep;
            final bool isCurrent = index == currentStep;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: index <= currentStep
                    ? AppColors.lateTasksBackground
                    : null,
                color: index > currentStep ? Colors.grey.shade300 : null,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.bounceInOut,
                width: 25.w,
                height: 25.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: currentStep <= index
                      ? LinearGradient(
                          colors: [AppColors.white, AppColors.white],
                        )
                      : AppColors.lateTasksBackground,
                ),
                alignment: Alignment.center,
                child: Text(
                  steps[index],
                  style: TextStyle(
                    color: isPast
                        ? Colors.white
                        : isCurrent
                            ? Colors.black
                            : Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            );
          } else {
            // Line between steps
            final int lineIndex = i ~/ 2;
            final bool isFilled = lineIndex < currentStep;

            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 1.4.h,
                decoration: BoxDecoration(
                  gradient: isFilled ? AppColors.lateTasksBackground : null,
                  color: isFilled ? null : Colors.grey.shade300,
                ),
              ),
            );
          }
        }),
      ),
    );
  }
}
