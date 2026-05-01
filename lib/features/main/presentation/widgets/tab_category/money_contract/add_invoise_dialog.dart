import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/image_pick_helper.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/money_contract/money_contract_body.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class AddInvoiseDialog extends StatefulWidget {
  const AddInvoiseDialog({super.key});

  @override
  State<AddInvoiseDialog> createState() => _AddInvoiseDialogState();
}

class _AddInvoiseDialogState extends State<AddInvoiseDialog> {
  XFile? image;
  final TextEditingController ammountController = TextEditingController();
  @override
  void initState() {
    super.initState();
    ammountController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    ammountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "فاتورة الشراء ",
            style: AppTextStyles.fontCairo18DarkBlueMedium,
          ),
          SizedBox(height: 20.h),
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5F5F5),
              hintText: "اضافة ملاحظة على الفاتورة",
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
            ),
          ),
          SizedBox(height: 16.h),
          TextField(
            keyboardType: TextInputType.number,
            controller: ammountController,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5F5F5),
              hintText: "ادخل التكلفة الشرائية",
              hintStyle: AppTextStyles.fontCairo12GreyRegular,

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(10.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.gradientOrangeDark),
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (image != null)
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Image Container
                    Container(
                      width: 60.w,
                      height: 86.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        image: DecorationImage(
                          image: FileImage(File(image!.path)),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Edit Icon Overlaid Inside the Image
                    PositionedDirectional(
                      top: -5.r,
                      end: -5.r,
                      child: GestureDetector(
                        onTap: () {
                          showCustomContractDialog(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: Offset(0, -2),
                              ),
                            ],
                          ),
                          padding: EdgeInsets.all(4.r),
                          child: Icon(
                            Icons.edit,
                            size: 18.sp,
                            color: AppColors.gradientOrangeDark,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              if (image == null) ...[
                DottedBorder(
                  radius: Radius.circular(7.r),
                  borderType: BorderType.RRect,
                  color: AppColors.greenSuccess,
                  strokeWidth: 0.5,
                  padding: EdgeInsets.zero,
                  borderPadding: EdgeInsets.zero,
                  dashPattern: const [5, 2],
                  child: GestureDetector(
                    onTap: () async {
                      final newImage =
                          await ImagePickHelper.pickImageFromGallery();
                      if (newImage != null) {
                        setState(() {
                          image = newImage;
                        });
                      }
                    },
                    child: Container(
                      width: 50.w,
                      height: 50.h,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: AppColors.lightGreyBackground,
                        borderRadius: BorderRadius.circular(7.r),
                      ),
                      child: Icon(Icons.add, color: AppColors.deepBlack),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Text(
                  "اضافة صور الفاتورة",
                  style: AppTextStyles.fontCairo18DarkBlueMedium,
                ),
              ],
            ],
          ),
          SizedBox(height: 20.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12.5.h),
                backgroundColor: AppColors.gradientOrangeDark,
                disabledBackgroundColor: AppColors.gradientOrangeDark.withAlpha(
                  100,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22.r),
                ),
              ),
              onPressed:
                  image == null || ammountController.text.isEmpty
                      ? null
                      : () {
                        final transaction = TransactionModel(
                          ammount: ammountController.text,
                          date: DateFormat("d/M/yyyy").format(DateTime.now()),
                          invoiseImage: image!.path,
                        );
                        context.pop(transaction);
                        InAppNotification.showTopNotification(
                          context,
                          InAppNotification.successStyle(
                            "تم الارسال  بنجاح",
                          ),
                        );
                      },
              child: Text(
                "ارسال",
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showCustomContractDialog(BuildContext context) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: AppColors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(image!.path), // Display current image
                  fit: BoxFit.fill,
                  width: 345.w,
                  height: 592.h,
                ),
              ),
              SizedBox(height: 22.h),
              ElevatedButton.icon(
                onPressed: () async {
                  final newImage = await ImagePickHelper.pickImageFromGallery();
                  if (newImage != null) {
                    // Update the parent widget's image
                    setState(() {
                      image = newImage;
                    });
                    Navigator.pop(dialogContext); // Close the dialog
                  }
                },
                icon: SvgPicture.asset(AppIcons.uploadImage),
                label: Text(
                  "رفع صورة أخرى",
                  style: AppTextStyles.fontCairo14DBlackSemiBold.copyWith(
                    color: AppColors.gradientOrangeDark,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
