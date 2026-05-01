import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:overlay_support/overlay_support.dart';

class AddContractDialog extends StatelessWidget {
  const AddContractDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(20.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("اضافة تعهد", style: AppTextStyles.fontCairo18DarkBlueMedium),
          SizedBox(height: 20.h),
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5F5F5),
             hintText: AppStrings.instance.writeYourNoteshere,
              hintStyle: AppTextStyles.fontCairo12GreyRegular,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10),
              ),
      
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          SizedBox(width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 12.5.h),
                backgroundColor:AppColors.workingTaskColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ),
              onPressed: () {
                    InAppNotification.showTopNotification(context,InAppNotification.successStyle("تم رفع التعهد بنجاح"));
                context.pop();
              },
              child: Text(
                AppStrings.instance.uploadContract,
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

