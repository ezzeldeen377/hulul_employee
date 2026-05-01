import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul_employee/features/task_manager/data/models/client_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_state.dart';

class AddClientDetailsTabContent extends StatelessWidget {
  const AddClientDetailsTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddTaskCubit>();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadiusDirectional.only(
          topEnd: Radius.circular(25.r),
          topStart: Radius.circular(0),
          bottomEnd: Radius.circular(25.r),
          bottomStart: Radius.circular(25.r),
        ),
      ),
      padding: EdgeInsets.all(10.0.r),
      child: BlocBuilder<AddTaskCubit, AddTaskState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTitle(AppStrings.instance.clientName, isRequired: true),
                SizedBox(height: 10.h),
                CustomDropdownMenu<ClientModel>(
                  items: state.clients,
                  hint: AppStrings.instance.enterClientName,
                  itemToString: (client) => client.name,
                  horizontalPadding: 24,
                  onChanged: (client) {
                    if (client != null) {
                      cubit.selectClient(client);
                    }
                  },
                  backgroundColor: AppColors.white,
                  isExpanded: true,
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.clientNumber, isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  borderRadius: 10.r,
                  hintText: AppStrings.instance.enterClientNumber,
                  // Auto-fill from selected client? Use controller
                  controller: TextEditingController(
                    text: state.selectedClient?.phone ?? '',
                  ),
                  isEnabled: false, // Read-only if selected from dropdown
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  hintStyle: AppTextStyles.fontCairo14GreyRegular.copyWith(
                    color: AppColors.deepGreyBlue,
                  ),
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.address, isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  borderRadius: 10.r,
                  hintText: AppStrings.instance.enterClientAddress,
                  controller: cubit.addressController,
                  verticalContentPadding: 12.h,
                  horizontalContentPadding: 10.w,
                  hintStyle: AppTextStyles.fontCairo14GreyRegular.copyWith(
                    color: AppColors.deepGreyBlue,
                  ),
                  textStyle: AppTextStyles.fontCairo14DeepGreyBlueRegular,
                ),
                SizedBox(height: 10.h),
              ],
            ),
          );
        },
      ),
    );
  }
}
