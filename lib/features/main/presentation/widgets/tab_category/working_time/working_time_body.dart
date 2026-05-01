import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/di/di.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/features/main/data/models/work_hours_model.dart';
import 'package:hulul_employee/features/main/presentation/cubit/working_time/working_time_cubit.dart';
import 'package:hulul_employee/features/main/presentation/cubit/working_time/working_time_state.dart';

class WorkingTimeBody extends StatelessWidget {
  const WorkingTimeBody({super.key});

  @override
  Widget build(BuildContext context) {
    final token = context.read<GlobalCubit>().state.token ?? '';
    return BlocProvider(
      create: (context) => getIt<WorkingTimeCubit>()..getWorkHours(token),
      child: const _WorkingTimeBodyView(),
    );
  }
}

class _WorkingTimeBodyView extends StatelessWidget {
  const _WorkingTimeBodyView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkingTimeCubit, WorkingTimeState>(
      builder: (context, state) {
        if (state.status == ViewStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == ViewStatus.failure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.errorMessage ?? AppStrings.instance.somethingWentWrong,
                  style: AppTextStyles.fontCairo14DarkBlueRegular,
                ),
                SizedBox(height: 10.h),
                CustomButton(
                  text: AppStrings.instance.retry,
                  onPressed: () {
                    final token = context.read<GlobalCubit>().state.token ?? '';
                    context.read<WorkingTimeCubit>().getWorkHours(token);
                  },
                ),
              ],
            ),
          );
        }

        final data = state.workHours;
        if (data == null || data.weekDays.isEmpty) {
          return Center(
            child: Text(
              AppStrings.instance.noTasksFound, // Or "No work hours found"
              style: AppTextStyles.fontCairo14DarkBlueRegular,
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              if (data.schedule != null) ...[
                Text(
                  Localizations.localeOf(context).languageCode == 'ar'
                      ? (data.schedule!.nameAr ?? '')
                      : (data.schedule!.nameEn ?? ''),
                  style: AppTextStyles.fontCairo16deepOrangeSemiBold,
                ),
                SizedBox(height: 16.h),
              ],
              _buildHeaderRow(),
              const Divider(height: 1),
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: data.weekDays.length,
                  separatorBuilder: (context, index) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final dayModel = data.weekDays[index];
                    return _buildDayRow(context, dayModel);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeaderRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              AppStrings.instance.day,
              style: AppTextStyles.fontCairo14DBlackSemiBold,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              AppStrings.instance.entryTime,
              style: AppTextStyles.fontCairo14DBlackSemiBold,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              AppStrings.instance.exitTime,
              style: AppTextStyles.fontCairo14DBlackSemiBold,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              AppStrings.instance.status,
              style: AppTextStyles.fontCairo14DBlackSemiBold,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayRow(BuildContext context, WeekDayModel dayModel) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final dayName = isAr ? (dayModel.day ?? '') : (dayModel.dayEn ?? '');
    final status = dayModel.status == 'working'
        ? AppStrings.instance.working
        : AppStrings.instance.holiday;
    final statusColor =
        dayModel.status == 'working' ? AppColors.greenSuccess : Colors.red;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              dayName,
              style: AppTextStyles.fontCairo12GreyRegular.copyWith(
                color: statusColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              dayModel.entryTime ?? '---------',
              style: AppTextStyles.fontCairo12SemiBlackRegular,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              dayModel.exitTime ?? '---------',
              style: AppTextStyles.fontCairo12SemiBlackRegular,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              status,
              style: AppTextStyles.fontCairo12GreyRegular.copyWith(
                color: statusColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}