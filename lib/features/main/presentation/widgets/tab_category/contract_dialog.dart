import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/image_pick_helper.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/core/widgets/view_full_image%20copy.dart';
import 'package:image_picker/image_picker.dart';

class ContractDialog extends StatefulWidget {
  const ContractDialog({
    super.key,
    this.onSubmit,
    this.cancelEnable=false,
    required this.title,
    this.buttonText,
  });
  final VoidCallback? onSubmit;
  final bool? cancelEnable;
  final String title;
  final String? buttonText;

  @override
  State<ContractDialog> createState() => _ContractDialogState();
}

class _ContractDialogState extends State<ContractDialog> {
  List<XFile> images = [];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.title, style: AppTextStyles.fontCairo18DarkBlueMedium),
          SizedBox(height: 20.h),
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5F5F5),
              hintText: "اضافة ملاحظة على العهدة",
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
          SizedBox(
            height: 50.h,
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (images.isNotEmpty)
                    ...List.generate(
                      images.length,
                      (index) => Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: GestureDetector(
                          onTap: () {
                            context.push(
                              ViewFullImage(
                                imageUrl: images[index].path,
                                tag: "image$index",
                              ),
                            );
                          },
                          child: Hero(
                            tag: "image$index",
                            child: Container(
                              width: 50.w,
                              height: 50.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                image: DecorationImage(
                                  image: FileImage(File(images[index].path)),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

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
                        final newImages =
                            await ImagePickHelper.pickMultipleImages() ?? [];
                        images = [...images, ...newImages];
                        setState(() {});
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
                  if (images.isEmpty)
                    Text(
                      "اضافة صور العهدة",
                      style: AppTextStyles.fontCairo18DarkBlueMedium,
                    ),
                ],
              ),
            ),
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
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ),
              onPressed:
                  images.isEmpty
                      ? null
                      : () {
                        widget.onSubmit?.call();
                        context.pop();
                      },
              child: Text(
                widget.buttonText?? "ارسال",
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ),
          ),
          if (widget.cancelEnable!) ...[
            SizedBox(height: 10.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 12.5.h),
                  backgroundColor: AppColors.white,
                  side: BorderSide(color: AppColors.gradientOrangeDark),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                ),
                onPressed: ()=> context.pop(),
                child: Text(
             "رفض",
                  style: AppTextStyles.fontCairo16deepOrangeSemiBold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
