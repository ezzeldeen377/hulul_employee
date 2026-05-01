import 'dart:io';
import 'package:intl/intl.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/utils/image_pick_helper.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_field.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/view_full_image.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_state.dart';

class AddTaskDetailsTabContent extends StatelessWidget {
  const AddTaskDetailsTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddTaskCubit>();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadiusDirectional.only(
          topEnd: Radius.circular(25.r),
          topStart: Radius.circular(25.r),
          bottomEnd: Radius.circular(25.r),
          bottomStart: Radius.circular(25.r),
        ),
      ),
      padding: const EdgeInsets.all(16.0),
      child: BlocBuilder<AddTaskCubit, AddTaskState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTitle(AppStrings.instance.taskTitleAr, isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: cubit.titleArController,
                  borderRadius: 10.r,
                  hintText: AppStrings.instance.enterTitleAr,
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.taskTitleEn, isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: cubit.titleEnController,
                  borderRadius: 10.r,
                  hintText: AppStrings.instance.enterTitleEn,
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.taskType, isRequired: true),
                SizedBox(height: 10.h),
                CustomDropdownField<String>(
                  value: state.selectedTypeId,
                  items: const ['1', '2', '3', '4'],
                  onChanged: (value) {
                    cubit.setTypeId(value);
                  },
                  itemLabelBuilder: (id) {
                    switch (id) {
                      case '1':
                        return AppStrings.instance.typeServices;
                      case '2':
                        return AppStrings.instance.typeMaintenance;
                      case '3':
                        return AppStrings.instance.typeInstallation;
                      case '4':
                        return AppStrings.instance.typeOther;
                      default:
                        return "Type $id";
                    }
                  },
                  borderRadius: 10.r,
                  hintText: AppStrings.instance.chooseTaskType,
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                  hintStyle: AppTextStyles.fontCairo14GreyRegular.copyWith(
                    color: AppColors.deepGreyBlue,
                  ),
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.startDate, isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: cubit.startDateController,
                  borderRadius: 10.r,
                  hintText: AppStrings.instance.startDateHint,
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                  readOnly: true,
                  onTap: () async {
                    final selectedDate = await showThemedDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (selectedDate != null) {
                      cubit.startDateController.text =
                          "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";
                    }
                  },
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.timeSelection, isRequired: true),
                SizedBox(height: 10.h),
                Row(
                  spacing: 10.w,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: cubit.startTimeController,
                        borderRadius: 10.r,
                        textAlign: TextAlign.center,
                        hintText: AppStrings.instance.chooseStartTime,
                        verticalContentPadding: 12.h,
                        horizontalContentPadding: 10.w,
                        textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                        readOnly: true,
                        onTap: () async {
                          final selectedTime = await showThemedTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (selectedTime != null) {
                            final now = DateTime.now();
                            final dt = DateTime(now.year, now.month, now.day,
                                selectedTime.hour, selectedTime.minute);
                            cubit.startTimeController.text =
                                DateFormat('hh:mm a').format(dt).toUpperCase();
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: CustomTextField(
                        controller: cubit.endTimeController,
                        borderRadius: 10.r,
                        textAlign: TextAlign.center,
                        hintText: AppStrings.instance.chooseEndTime,
                        verticalContentPadding: 12.h,
                        horizontalContentPadding: 10.w,
                        textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                        readOnly: true,
                        onTap: () async {
                          final selectedTime = await showThemedTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (selectedTime != null) {
                            final now = DateTime.now();
                            final dt = DateTime(now.year, now.month, now.day,
                                selectedTime.hour, selectedTime.minute);
                            cubit.endTimeController.text =
                                DateFormat('hh:mm a').format(dt).toUpperCase();
                          }
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.taskDetailsLabel, isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: cubit.detailsController,
                  borderRadius: 10.r,
                  hintText: AppStrings.instance.enterTaskDetails,
                  maxLines: 3,
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.issueImages),
                SizedBox(height: 10.h),
                SizedBox(
                  height: 60.h,
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (state.attachmentFiles.isNotEmpty)
                          ...List.generate(
                            state.attachmentFiles.length,
                            (index) => Padding(
                              padding: EdgeInsets.symmetric(horizontal: 3.w),
                              child: Stack(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      context.push(
                                        ViewFullImage(
                                          imageUrl:
                                              state.attachmentFiles[index].path,
                                          tag: "image$index",
                                        ),
                                      );
                                    },
                                    child: Hero(
                                      tag: "image$index",
                                      child: Container(
                                        width: 60.w,
                                        height: 60.h,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10.r,
                                          ),
                                          image: DecorationImage(
                                            image: FileImage(
                                              File(
                                                state
                                                    .attachmentFiles[index]
                                                    .path,
                                              ),
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: GestureDetector(
                                      onTap:
                                          () => cubit.removeAttachment(index),
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.close,
                                          size: 15,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        SizedBox(width: 6.w),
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
                                  await ImagePickHelper.pickMultipleImages() ??
                                  [];
                              cubit.addAttachments(newImages);
                            },
                            child: Container(
                              width: 60.w,
                              height: 60.h,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: AppColors.lightGreyBackground,
                                borderRadius: BorderRadius.circular(7.r),
                              ),
                              child: Icon(
                                Icons.add,
                                color: AppColors.deepBlack,
                              ),
                            ),
                          ),
                        ),
                        if (state.attachmentFiles.isEmpty) ...[
                          SizedBox(width: 10.w),
                          Text(
                            AppStrings.instance.addTaskImages,
                            style: AppTextStyles.fontCairo14DarkBlueMedium,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
