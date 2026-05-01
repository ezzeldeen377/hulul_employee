import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/view_full_image.dart';

class TaskDetailsTabContent extends StatefulWidget {
  const TaskDetailsTabContent({super.key,});
  @override
  State<TaskDetailsTabContent> createState() => _TaskDetailsTabContentState();
}

class _TaskDetailsTabContentState extends State<TaskDetailsTabContent> {
 
  List<String> taskImages = List.filled(
                          5,
                          "https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80",
                        );


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.lighterGrey,
      borderRadius: BorderRadiusDirectional.all(
      Radius.circular( 25.r)
      ),
    ),
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle( AppStrings.instance.taskName),
            SizedBox(height: 10.h),
              CustomTextField(
              borderRadius: 10.r,
              initValue: "تغير سباكه",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              
              
            ),
             SizedBox(height: 10.h),
            buildTitle(AppStrings.instance.timeSelection),
             SizedBox(height: 10.h),
                 CustomTextField(
              borderRadius: 10.r,
              initValue:"10:00 ص - 05:00 م",
              verticalContentPadding: 12.h,
              horizontalContentPadding: 10.w,
              textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
              
              
              
            ),
             SizedBox(height: 10.h),
            buildTitle( AppStrings.instance.issueImages),
             SizedBox(height: 10.h),
                SizedBox(
            height: 60.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: taskImages.length,
              separatorBuilder: (context, index) => SizedBox(width: 10.w),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    context.push(
                      ViewFullImage(
                        imageUrl: taskImages[index],
                        tag: "editImage$index",
                      ),
                    );
                  },
                  child: Hero(
                    tag: "editImage$index",
                    child: Container(
                      width: 80.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        image: DecorationImage(
                          image: NetworkImage(taskImages[index]),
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
        ),
      ),
    );
  }




}