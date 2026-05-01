import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/view_full_image.dart';

class TaskImagesGallery extends StatelessWidget {
  final List<String> images;

  const TaskImagesGallery({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(AppIcons.images),
            SizedBox(width: 6.w),
            Text(
              AppStrings.instance.issueImages,
              style: AppTextStyles.fontCairo14DarkBlackMedium,
            ),
          ],
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 60.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            separatorBuilder: (context, index) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.push(
                    ViewFullImage(
                      imageUrl: images[index],
                      tag: "image$index",
                    ),
                  );
                },
                child: Hero(
                  tag: "image$index",
                  child: Container(
                    width: 80.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      image: DecorationImage(
                        image: NetworkImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}