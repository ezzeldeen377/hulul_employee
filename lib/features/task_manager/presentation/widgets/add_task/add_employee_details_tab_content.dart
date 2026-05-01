import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul_employee/features/task_manager/data/models/technician_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_state.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/edit_task/employee_details_tab_content.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';

class AddEmployeeDetailsTabContent extends StatelessWidget {
  const AddEmployeeDetailsTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddTaskCubit>();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.lighterGrey,
          borderRadius: BorderRadiusDirectional.only(
            topEnd: Radius.circular(0.r),
            topStart: Radius.circular(25.r),
            bottomEnd: Radius.circular(25.r),
            bottomStart: Radius.circular(25.r),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10.0.w, vertical: 20.h),
        child: BlocBuilder<AddTaskCubit, AddTaskState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTitle(
                  AppStrings.instance.selectEmployeesLabel,
                  isRequired: true,
                ),
                SizedBox(height: 10.h),
                if (state.techniciansStatus == ViewStatus.loading)
                  const Center(child: CircularProgressIndicator())
                else
                  CustomDropdownMenu<TechnicianModel>(
                    items: state.technicians,
                    hint: AppStrings.instance.selectEmployeeHint,
                    itemToString: (TechnicianModel tech) => tech.name,
                    onChanged: (TechnicianModel? tech) {
                      if (tech != null) {
                        cubit.selectTechnician(tech);
                      }
                    },
                    horizontalPadding: 16,
                    backgroundColor: AppColors.white,
                    isExpanded: true,
                  ),
                if (state.selectedTechnicians.isEmpty) SizedBox(height: 20.h),
                ...state.selectedTechnicians.asMap().entries.map((entry) {
                  final index = entry.key;
                  final tech = entry.value;
                  // Mapping TechnicianModel back to the legacy Employee model used by buildEmptyEmployeeCard
                  final employee = Employee(
                    name: tech.name,
                    phone: tech.phone,
                    imageUrl: tech.profilePhotoUrl,
                  );

                  return Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Stack(
                      children: [
                        buildEmptyEmployeeCard(employee, isFirst: index == 0),
                        PositionedDirectional(
                          top: 10,
                          end: 10,
                          child: GestureDetector(
                            onTap: () => cubit.removeTechnician(tech.id),
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                if (state.techniciansStatus == ViewStatus.failure)
                  Center(
                    child: TextButton(
                      onPressed: () {
                        final token = context.read<GlobalCubit>().state.token;
                        if (token != null) {
                          cubit.loadTechnicians(token);
                        }
                      },
                      child: Text(AppStrings.instance.retryLoadingEmployees),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
