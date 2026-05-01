import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class ClientInfoCard extends StatelessWidget {
  final String name;
  final String phone;
  final String address;
  final String location;
  final String imageUrl;
  final Color statusColor;

  const ClientInfoCard({
    super.key,
    required this.name,
    required this.phone,
    required this.address,
    required this.location,
    required this.imageUrl,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 15.h,
          horizontal: 10.w,
        ),
        child: Row(
          children: [
            Container(
              height: 120.h,
              width: 80.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.fill,
                ),
                shape: BoxShape.rectangle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppIcons.userColored),
                      SizedBox(width: 6.w),
                      Text(
                        AppStrings.instance.getNameEmployee(name),
                        style: AppTextStyles.fontCairo14DarkBlackMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      SvgPicture.asset(AppIcons.phoneColored),
                      SizedBox(width: 6.w),
                      Text(
                        AppStrings.instance.getPhoneEmployee(phone),
                        style: AppTextStyles.fontCairo14DarkBlackMedium,
                      ),
                      SizedBox(width: 6.w),
                      GestureDetector(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: phone));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: statusColor,
                              content: Text(AppStrings.instance.phoneCopied),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        child: Icon(
                          Icons.copy,
                          color: AppColors.darkBlue,
                          size: 20.r,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      SizedBox(width: 5.w),
                      SvgPicture.asset(AppIcons.addressColored),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(
                          AppStrings.instance.getAddressEmployee(address),
                          style: AppTextStyles.fontCairo14DarkBlackMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      SvgPicture.asset(AppIcons.locationColored),
                      SizedBox(width: 6.w),
                      Text(
                        location,
                        style: AppTextStyles.fontUrbanist11DarkBlueRegular.copyWith(
                          color: AppColors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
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