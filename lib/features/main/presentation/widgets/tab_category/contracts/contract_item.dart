import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/main/data/models/contract_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ContractItem extends StatelessWidget {
  final ContractModel contract;

  const ContractItem({super.key, required this.contract});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadius.circular(10.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 13.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            contract.title,
            style: AppTextStyles.fontCairo16SemiBlackSemiBold,
          ),
          SizedBox(height: 20.h),
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              topRight: Radius.circular(10.r),
            ),
            child: CachedNetworkImage(
              imageUrl: contract.imageUrl,
              height: 100.h,
              width: double.infinity,
              fit: BoxFit.fitWidth,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryOrange,
                  strokeWidth: 2,
                ),
              ),
              errorWidget: (context, url, error) => const Icon(
                Icons.error,
                color: Colors.red,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => showCustomContractDialog(context,contract.imageUrl),
                child: Row(
                  children: [
                    SvgPicture.asset(AppIcons.view),
                    SizedBox(width: 10.w),
                    Text(
                      "عرض العقد",
                      style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                        color: AppColors.semiBlack,
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  downloadContractImage(context,contract.imageUrl);
                },
                child: Row(
                  children: [
                    SvgPicture.asset(AppIcons.download),
                    SizedBox(width: 10.w),
                    Text(
                      "تحميل العقد",
                      style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                        color: AppColors.semiBlack,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

void showCustomContractDialog(BuildContext context,String imageUrl) {
  showDialog(
    barrierDismissible: true,
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: AppColors.transparent,
        insetPadding:  EdgeInsets.symmetric(horizontal: 15.w,),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.fill,
                width: 345.w,
                height: 592.h,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryOrange,
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(
                  Icons.error,
                  color: Colors.red,
                ),
              ),
            ),
             SizedBox(height: 22.h),
             ElevatedButton.icon(
                onPressed: () {
                  // TODO: download logic
                  downloadContractImage(context,imageUrl);
                  Navigator.pop(context);
                },
                icon: SvgPicture.asset(AppIcons.download, colorFilter: const ColorFilter.mode(AppColors.gradientOrangeDark, BlendMode.srcIn)),
                label:  Text('تحميل العقد',style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                  color: AppColors.gradientOrangeDark,
                ),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  padding:  EdgeInsets.symmetric(horizontal: 44.w, vertical: 10.h),
                ),
              ),
            // You can also add more information here if needed
          ],
        ),
      );
    },
  );
}

  Future<void> downloadContractImage(BuildContext context,String imageUrl) async {
    try {
      // Request permission
      if (await Permission.storage.request().isGranted) {
        // Fetch image data
        final response = await http.get(Uri.parse(imageUrl));
        final bytes = response.bodyBytes;

        // Get device directory
       final directory = Platform.isAndroid 
           ? await getExternalStorageDirectory() // Android specific directory
           : await getApplicationDocumentsDirectory(); // iOS specific directory
        
        final filePath = Platform.isAndroid
           ? '${directory?.path}/Download/contract_${DateTime.now().millisecondsSinceEpoch}.jpg'
           : '${directory?.path}/contract_${DateTime.now().millisecondsSinceEpoch}.jpg';

        // Save to file
        final file = File(filePath);
        await file.writeAsBytes(bytes);
        print(filePath);
         InAppNotification.showTopNotification(
              context,
              InAppNotification.successStyle("تم تحميل العقد بنجاح"),
            );
      } else {
        Fluttertoast.showToast(
          msg: 'Permission denied',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      print("Download failed: $e");
      Fluttertoast.showToast(
        msg: "ownload failed: $e",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }
}