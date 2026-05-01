import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';

class SummaryContent extends StatelessWidget {
  const SummaryContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
        double monthlyTempWorkerCost =
            state.tempWorkerData.isSelected
                ? state.tempWorkerData.workerCount *
                    state.tempWorkerData.workHours *
                    state.tempWorkerData.hourlyRate *
                    30
                : 0;

        double weeklyTempWorkerCost = monthlyTempWorkerCost / 4;

        double monthlyFixedWorkerCost =
            state.fixedWorkerData.isSelected
                ? state.fixedWorkerData.workerCount *
                    state.fixedWorkerData.monthlySalary
                : 0;

        double weeklyFixedWorkerCost = monthlyFixedWorkerCost / 4;

        double monthlyTransportCost =
            state.transportationData.isSelected
                ? state.transportationData.shiftsCount *
                    state.transportationData.shiftCost
                : 0;

        double weeklyTransportCost = monthlyTransportCost / 4;

        double totalMonthlyCost =
            monthlyTempWorkerCost +
            monthlyFixedWorkerCost +
            monthlyTransportCost;
        double totalWeeklyCost =
            weeklyTempWorkerCost + weeklyFixedWorkerCost + weeklyTransportCost;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCostRow("تكاليف النقل شهريا", monthlyTransportCost),
            _buildCostRow("تكاليف النقل اسبوعيا", weeklyTransportCost),
            _buildCostRow(
              "تكاليف العمالة شهريا",
              monthlyTempWorkerCost + monthlyFixedWorkerCost,
            ),
            _buildCostRow(
              "تكاليف العمالة اسبوعيا",
              weeklyTempWorkerCost + weeklyFixedWorkerCost,
            ),
            Divider(color: Colors.grey.shade300),
            _buildCostRow(
              "التكلفة الإجمالية للعمالة والنقل شهريا",
              totalMonthlyCost,
              isTotal: true,
            ),
            Divider(color: Colors.grey.shade300),
            _buildCostRow(
              "الإجمالي: ${totalMonthlyCost.toStringAsFixed(0)} ريال",
              0,
              showValue: false,
              mainAxisAlignment: MainAxisAlignment.center,
            ),
          ],
        );
      },
    );
  }

  Widget _buildCostRow(
    String title,
    double value, {
    bool isTotal = false,
    bool showValue = true,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.spaceBetween,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: mainAxisAlignment,
        children: [
          Text(
            title,
            style: AppTextStyles.fontCairo12DarkBlueRegular.copyWith(
              color: isTotal ? AppColors.gradientOrangeDark : null,
            ),
          ),
          if (showValue)
            Text.rich(
              TextSpan(
                text: value.toStringAsFixed(0),
                style: AppTextStyles.fontCairo16BlackBold.copyWith(
                  color: isTotal ? AppColors.gradientOrangeDark : null,
                ),
                children: [
                  TextSpan(
                    text: " ريال",
                    style: AppTextStyles.fontCairo12DarkBlueRegular.copyWith(
                      color: isTotal? AppColors.gradientOrangeDark : null,
                    ),
                  ),
                ]
              ),

            ),
        ],
      ),
    );
  }
}
