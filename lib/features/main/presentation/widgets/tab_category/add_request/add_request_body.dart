import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_field.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';

class AddRequestBody extends StatefulWidget {
  const AddRequestBody({super.key});

  @override
  State<AddRequestBody> createState() => _AddRequestBodyState();
}

class _AddRequestBodyState extends State<AddRequestBody> {
  final List<String> requestType = ["إجازة", "إذن", "دوام مرن", "صورة عقد"];
  final List<String> managers = [
    "احمد قاسم “قسم الموارد البشرية”",
    "محمد طه “قسم الخزن”",
    "ايمن علي “مدير مباشر”",
    "يوسف سمير “مدير عام”",
  ];
  final TextEditingController requestTypeController = TextEditingController();
  final TextEditingController managerController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  bool isActive = false;
  @override
  void initState() {
    super.initState();

    // Add listeners to all controllers
    noteController.addListener(_updateIsActive);
    managerController.addListener(_updateIsActive);
    requestTypeController.addListener(_updateIsActive);

    // Initial check
    _updateIsActive();
  }

  void _updateIsActive() {
    final shouldBeActive =
        noteController.text.isNotEmpty &&
        managerController.text.isNotEmpty &&
        requestTypeController.text.isNotEmpty;

    if (shouldBeActive != isActive) {
      setState(() {
        isActive = shouldBeActive;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
      color: AppColors.white,
      child: Column(
        children: [
          CustomDropdownMenu<String>(
            textEditingController: requestTypeController,
            itemToString: (p0) => p0,
            horizontalPadding: 30,
            items: requestType,
            value: requestType.first,
            hint: "اختر نوع الطلب ",
            onChanged: (value) {
              // Handle dropdown value change
            },
          ),
          SizedBox(height: 24.h),
          TextField(
            maxLines: 3,
            controller: noteController,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5F5F5),
              hintText: "اضافة ملاحظة",
              hintStyle: AppTextStyles.fontCairo12GreyRegular,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10),
              ),

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: AppColors.gradientOrangeDark,
                  width: 1.w,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          CustomDropdownMenu<String>(
            textEditingController: managerController,
            itemToString: (p0) => p0,
            horizontalPadding: 30,
            items: managers,
            value: managers.first,
            hint: "ارسال الطلب الى",
            onChanged: (value) {
              // Handle dropdown value change
            },
          ),
          SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                backgroundColor: AppColors.gradientOrangeDark,
                disabledBackgroundColor: AppColors.gradientOrangeDark.withAlpha(
                  100,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ),
              onPressed: isActive ? _submite : null,
              child: Text(
                "ارسال الطلب",
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _submite() {
    InAppNotification.showTopNotification(
      context,
      InAppNotification.successStyle("تم ارسال الطلب بنجاح "),
    );
    noteController.clear();
    managerController.clear();
    requestTypeController.clear();
FocusScope.of(context).unfocus();
  }
}
