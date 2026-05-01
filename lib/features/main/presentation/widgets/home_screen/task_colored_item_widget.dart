import 'package:flutter/material.dart';
import 'package:flutter_image_stack/flutter_image_stack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/overlapping_avaters.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/priority_widget.dart';

class TaskColoredItemWidget extends StatelessWidget {
  final TaskItemModel taskItem;

  const TaskColoredItemWidget({
    super.key,
    required this.taskItem,
    
  });
  final List<String> _images = const[
    'https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1612626256634-991e6e977fc1?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1712&q=80',
    'https://images.unsplash.com/photo-1593642702749-b7d2a804fbcf?ixid=MXwxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1400&q=80'
  ];
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(AppRoutes.workerTaskDetails,arguments: taskItem),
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
                  color: AppColors.background,
                    borderRadius: BorderRadiusDirectional.only(
                    bottomStart: Radius.circular(20.r),
                    bottomEnd: Radius.circular(20.r),
                    topEnd: Radius.circular(20.r),
                    topStart: Radius.circular(taskItem.isPriority? 0:20.r),
                  ),
                  border: Border.all(
                    color:taskItem. status.color,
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
                        SvgPicture.asset(AppIcons.clockColored),
                        SizedBox(width: 6.w),
                        Text(
                          taskItem.time,
                          style: AppTextStyles.fontUrbanist11DarkBlueRegular,
                        ),
                        Spacer(),
                        OverlappingAvatars(
                          imageUrls: _images,maxVisible: 2,

                        ),
                  //  Directionality(
                  //   textDirection: TextDirection.ltr,
                  //    child: Wrap(spacing: -15.w,
                  //           children: [
                  //             ..._images.map((image) {
                  //               return Container(
                  //                 height: 30.r,
                  //                 width: 30.r,
                  //                 decoration: BoxDecoration(
                  //                   image:DecorationImage(image: NetworkImage(image) ),
                  //                   shape: BoxShape.circle,
                  //                  border: Border.all(
                  //                    color: Colors.white,
                  //                    width: 2
                  //                  ),
                  //                 )
                  //               );
                  //             }),
                  //             CircleAvatar(
                  //               backgroundColor:AppColors.orange,
                  //               radius: 15.r,
                  //               child: Text(
                  //                 '+3',
                  //                 style: TextStyle(
                  //                   color: AppColors.white,
                  //                   fontSize: 12,
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //    ),
                  //  ),
              SizedBox(width: 5.w,)
                      ],
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.addressColored),
                        SizedBox(width: 6.w),
                        Text(
                          taskItem.location,
                          style: AppTextStyles.fontUrbanist11DarkBlueRegular,
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.locationColored),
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
                            color: const Color(0xFFE0E4E8),
                            borderRadius: BorderRadius.circular(20.r),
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
