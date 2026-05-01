import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';

class AdvancesBody extends StatefulWidget {
  const AdvancesBody({super.key});

  @override
  State<AdvancesBody> createState() => _AdvancesBodyState();
}

class _AdvancesBodyState extends State<AdvancesBody> {
  final TextEditingController ammountController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();

    // Add listeners to both controllers to check if they are empty
    ammountController.addListener(_checkFields);
    reasonController.addListener(_checkFields);
  }

  @override
  void dispose() {
    ammountController.dispose();
    reasonController.dispose();
    super.dispose();
  }

  void _checkFields() {
    setState(() {
      // Enable button only if both fields have text
      isButtonEnabled =
          ammountController.text.isNotEmpty && reasonController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('قيمة السلفة', style: AppTextStyles.fontCairo16BlackSemiBold),
          SizedBox(height: 16.h),
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            controller: ammountController,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5F5F5),
              hintText: "اكتب قيمة السلفة",
              hintStyle: AppTextStyles.fontCairo12GreyRegular,

              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10.r),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.gradientOrangeDark),
                borderRadius: BorderRadius.circular(10.r),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: 14.h,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("الحد الادنى", style: AppTextStyles.fontCairo12GreyRegular),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "50",
                      style: AppTextStyles.fontCairo12GreyBold,
                    ),
                    TextSpan(
                      text: " ريال",
                      style: AppTextStyles.fontCairo12GreySemiBold,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("الحد الاقصى", style: AppTextStyles.fontCairo12GreyRegular),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "500",
                      style: AppTextStyles.fontCairo12GreyBold,
                    ),
                    TextSpan(
                      text: " ريال",
                      style: AppTextStyles.fontCairo12GreySemiBold,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          TextField(
            maxLines: 4,
            controller: reasonController,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5F5F5),
              hintText: "سبب السلفة",
              hintStyle: AppTextStyles.fontCairo12GreyRegular,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10.r),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.gradientOrangeDark),
                borderRadius: BorderRadius.circular(10.r),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: 14.h,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12.5.h),
                backgroundColor: AppColors.gradientOrangeDark,
                foregroundColor: AppColors.white,
                disabledBackgroundColor: AppColors.gradientOrangeDark.withAlpha(
                  80,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ),
              onPressed: isButtonEnabled ? sendRequest : null,
              child: Text(
                "طلب السلفة",
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ),
          ),
        ],
      ),
    );
  }

  sendRequest() {
    InAppNotification.showTopNotification(
      context,
      InAppNotification.successStyle("تم ارسال طلب السلفة بنجاح"),
    );
    reasonController.clear();
    ammountController.clear();
    FocusScope.of(context).unfocus();
  }
}
