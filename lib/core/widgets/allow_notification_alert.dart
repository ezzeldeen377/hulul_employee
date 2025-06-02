import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class AllowNotificationAlert extends StatefulWidget {
  final VoidCallback? onAllow;
  final VoidCallback? onDeny;
  final String? title;
  final String? description;

  const AllowNotificationAlert({
    super.key,
    this.onAllow,
    this.onDeny,
    this.title,
    this.description,
  });

  @override
  State<AllowNotificationAlert> createState() => _AllowNotificationAlertState();

  // Static method to show the dialog
  static Future<void> show(
    BuildContext context, {
    VoidCallback? onAllow,
    VoidCallback? onDeny,
    String? title,
    String? description,
    bool barrierDismissible = true,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: AppColors.darkBlack.withOpacity(0.5),
      builder: (BuildContext context) {
        return AllowNotificationAlert(
          onAllow: onAllow,
          onDeny: onDeny,
          title: title,
          description: description,
        );
      },
    );
  }
}

class _AllowNotificationAlertState extends State<AllowNotificationAlert> {
  bool isNotificationEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.darkBlack.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Close button
            Align(
              alignment: Alignment.topLeft,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  widget.onDeny?.call();
                },
                child: Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: BoxDecoration(
                    color: AppColors.darkBlack,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close,
                    color: AppColors.white,
                    size: 18.sp,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Horizontal Row Layout
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Bell Icon with notification badge
                Center(
                  child: Lottie.asset(
                    'assets/animations/notification.json',
                    height: 100.h,
                    width: 100.w,
                    fit: BoxFit.contain,
                    repeat: true,
                  ),
                ),
                
                SizedBox(width: 16.w),
                
                // Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title in Arabic
                      Text(
                        widget.title ?? 'تفعيل اشعارات التطبيق',
                        style: AppTextStyles.fontNotoSans18DarkBlackBold,
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                      
                      SizedBox(height: 8.h),
                      
                      // Description in Arabic
                      Text(
                        widget.description ?? 'ونوصلك كل عروضنا',
                        style: AppTextStyles.fontNotoSans14LightBlueBold.copyWith(
                          color: AppColors.grey,
                        ),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 24.h),
            
            // Toggle Switch Row
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'السماح بالإشعارات',
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  Switch(
                    value: isNotificationEnabled,
                    onChanged: (value) async {
                      setState(() {
                        isNotificationEnabled = value;
                      });
                      
                      if (value) {
                        // Call the onAllow callback to request notification permission
                        widget.onAllow?.call();
                        // Close the dialog after allowing
                        Navigator.of(context).pop();
                      } else {
                        widget.onDeny?.call();
                      }
                    },
                    activeColor: AppColors.primaryOrange,
                    activeTrackColor: AppColors.primaryOrange.withOpacity(0.3),
                    inactiveThumbColor: AppColors.grey,
                    inactiveTrackColor: AppColors.lightGrey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}