import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/priority_widget.dart';

class ManagerTaskItemWidget extends StatelessWidget {
 final TaskItemModel taskItem;
  const ManagerTaskItemWidget({
    super.key,
    required this.taskItem,
  });

  

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
            onTap: () => context.pushNamed(AppRoutes.supervoisrTaskDetails,arguments: taskItem),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(taskItem.isPriority)
                 PriorityWidget(color: taskItem.status.color,),

          Stack(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadiusDirectional.only(
                    bottomStart: Radius.circular(20.r),
                    bottomEnd: Radius.circular(20.r),
                    topEnd: Radius.circular(20.r),
                    topStart: Radius.circular(taskItem.isPriority? 0:20.r),
                  ),
                   border: Border.all(
                      color: taskItem.status.color,
                      width: .5
                    )
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      taskItem.title,
                      style: AppTextStyles.fontCairo16DarkBlueBold.copyWith(
                        fontSize: 12.h,
                      ),
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.clockColored,width: 16.w,height: 16.h,),
                        SizedBox(width: 6.w),
                        Text(
                          taskItem.time,
                          style: AppTextStyles.fontUrbanist11DarkBlueRegular,
                        ),
                      ],
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        SizedBox(width: 5.w,),
                        SvgPicture.asset(AppIcons.addressColored,width: 16.w,height: 16.h),
                        SizedBox(width: 10.w),
                        Text(
                          taskItem.location,
                          style: AppTextStyles.fontUrbanist11DarkBlueRegular,
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.locationColored,width: 16.w,height: 16.h),
                        SizedBox(width: 6.w),
                        Text(
                          taskItem.address,
                          style: AppTextStyles.fontUrbanist11DarkBlueRegular.copyWith(
                            color: AppColors.blue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F9FD),
                            borderRadius: BorderRadius.circular(7.r),
                          ),
                          child: Row(
                            children: [
                              Text(
                                '4h',
                                style: AppTextStyles.fontCairo11WhiteRegular.copyWith(
                                  color: const Color(0xFF7D8592),
                                ),
                              ),
                              SizedBox(width: 9.w),
                              const Icon(
                                Icons.access_time_filled,
                                size: 14,
                                color: Color(0xFF7D8592),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PositionedDirectional(
                top: 0,
                end: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: taskItem.status.color,
                    borderRadius: const BorderRadiusDirectional.only(
                      topEnd: Radius.circular(21),
                      bottomStart: Radius.circular(21),
                    ),
                  ),
                  child: Text(
                    taskItem.status.title,
                    style: AppTextStyles.fontCairo12WhiteMedium,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
