import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/widgets/alert_dialog.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/core/widgets/star_rating.dart';
import 'package:hulul_employee/core/widgets/view_full_image.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/add_contract_dialog.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/client_info_card.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/finish_task_dialog.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/other_employee.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/task_action_button.dart';
import 'package:hulul_employee/features/main/presentation/widgets/task_details/task_images_gallery.dart';
import 'package:slide_to_act/slide_to_act.dart';

class WorkerTaskDetailsScreen extends StatefulWidget {
   WorkerTaskDetailsScreen({super.key, required this.taskItem});
   TaskItemModel taskItem;

  @override
  State<WorkerTaskDetailsScreen> createState() => _WorkerTaskDetailsScreenState();
}

class _WorkerTaskDetailsScreenState extends State<WorkerTaskDetailsScreen> {
  bool isStarted = false;
  String elapsedTime = "00:00:00";
  late Timer timer;
  int seconds = 0;
@override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override
  void dispose() {
    if (isStarted) {
      timer.cancel();
    }
    super.dispose();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        seconds++;
        int hours = seconds ~/ 3600;
        int minutes = (seconds % 3600) ~/ 60;
        int remainingSeconds = seconds % 60;

        elapsedTime =
            "${hours.toString().padLeft(2, '0')}:"
            "${minutes.toString().padLeft(2, '0')}:"
            "${remainingSeconds.toString().padLeft(2, '0')}";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: widget.taskItem.status.gradient.copyWith(
            begin: AlignmentDirectional.topEnd,
            end: AlignmentDirectional.topStart,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 40.h),
            // Header with percentage and edit button
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                children: [
                  Text(
                   AppStrings.instance.taskDetails,
                    style: AppTextStyles.fontCairo16WhiteBold,
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 1),
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.r,vertical: 2.h),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.r),
                    topRight: Radius.circular(50.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClientInfoCard(
                        name: "محمد احمد السيد",
                        phone: "5555598422",
                        address: "3438 الدائري الشمالي- الرياض - السعوديه",
                        location: "Riyadh, Riyadh, Saudi Arabia",
                        imageUrl:
                            "https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80",
                        statusColor: widget.taskItem.status.color,
                      ),
                      Divider(),
                      Text(
                        "تغير سباكه",
                        style: AppTextStyles.fontCairo22DarkBlueBold,
                      ),
                      SizedBox(height: 14.h),
                      Row(
                        children: [
                          SvgPicture.asset(AppIcons.clockColored),
                          SizedBox(width: 6.w),
                          Text(
                            "10:00 ص - 05:00 م",
                            style: AppTextStyles.fontCairo14DarkBlackMedium,
                          ),
                        ],
                      ),
                      SizedBox(height: 14.h),
                      TaskImagesGallery(
                        images: List.filled(
                          5,
                          "https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80",
                        ),
                      ),
                      SizedBox(height: 14.h),
                      ExpansionTile(
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        initiallyExpanded: false,
                        title: Text(
                         AppStrings.instance.otherEmployeeInfo,
                          style: AppTextStyles.fontCairo14DarkBlueMedium,
                        ),
                        children: [
                          SizedBox(height: 10.h),
                          OtherEmployee(),
                          SizedBox(height: 10.h),
                          OtherEmployee(),
                          SizedBox(height: 10.h),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      TextField(
                        maxLines: 3,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFF5F5F5),
                          labelText: AppStrings.instance.writeYourNoteshere,
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: widget.taskItem.status.color,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Divider(),
                      if (widget.taskItem.status == TaskStatus.inProgress)
                        Center(
                          child: TextButton(
                            onPressed: () {
                              CustomAlertDialog.show(
                                context: context,
                                customContent: AddContractDialog(),
                              );
                            },
                            child: Text(
                              AppStrings.instance.addContract,
                              style: AppTextStyles.fontCairo14DarkBlackMedium
                                  .copyWith(color: AppColors.lateTasksColor),
                            ),
                          ),
                        ),
                      if (widget.taskItem.status == TaskStatus.completed) ...[
                        Text(
                          AppStrings.instance.clientRate,
                          style: AppTextStyles.fontCairo14DarkBlueMedium,
                        ),
                        Center(child: StarRating(rating: 4, size: 36.r)),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:widget.taskItem.status.isCompleted?null: BottomAppBar(
        color: AppColors.white,
        child: TaskActionButton(
          status: widget.taskItem.status,
          isStarted: isStarted,
          elapsedTime: elapsedTime,
          onSubmit: () async {
            if (!isStarted) {
              widget.taskItem = widget.taskItem.copyWith(
                status: TaskStatus.inProgress,
              );
              startTimer();
              isStarted = true;
              setState(() {});
            } else {
              await CustomAlertDialog.show(
                context: context,
                customContent: FinishTaskDialog(
                  onSubmit: () {
                    timer.cancel();
                    isStarted = false;
                    widget.taskItem  = widget.taskItem.copyWith(
                      status: TaskStatus.completed,
                    );
                  },
                ),
              );
              setState(() {});
            }
          },
        ),
      ),
    );
  }
}
