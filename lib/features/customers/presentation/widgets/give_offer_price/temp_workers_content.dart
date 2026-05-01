import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/item_imput_card.dart';

class TempWorkersContent extends StatelessWidget {
  const TempWorkersContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
        final cubit = context.read<GiveOfferPriceCubit>();
        return   Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildTitle("عدد العمالة يوميا", isRequired: true),
                  SizedBox(height: 10.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        quantityButton('-', () {
                          if (state.tempWorkerData.workerCount > 0) {
                            cubit.updateTempWorkerCount(state.tempWorkerData.workerCount - 1);
                          }
                        }),
                        Expanded(
                          child: Center(
                            child: Text(
                              '${state.tempWorkerData.workerCount}',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ),
                        quantityButton('+', () {
                          cubit.updateTempWorkerCount(state.tempWorkerData.workerCount + 1);
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildTitle("عدد ساعات العمل", isRequired: true),
                  SizedBox(height: 10.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        quantityButton('-', () {
                          if (state.tempWorkerData.workHours > 0) {
                            cubit.updateTempWorkerHours(state.tempWorkerData.workHours - 1);
                          }
                        }),
                        Expanded(
                          child: Center(
                            child: Text(
                              '${state.tempWorkerData.workHours}',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ),
                        quantityButton('+', () {
                          cubit.updateTempWorkerHours(state.tempWorkerData.workHours + 1);
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle("تكلفة الساعة للعامل", isRequired: true),
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 8.w,
                vertical: 4.h,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  quantityButton('-', () {
                    if (state.tempWorkerData.hourlyRate > 0) {
                      cubit.updateTempWorkerHourlyRate(state.tempWorkerData.hourlyRate - 1);
                    }
                  }),
                  Expanded(
                    child: Center(
                      child: Text(
                        '${state.tempWorkerData.hourlyRate.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ),
                  quantityButton('+', () {
                    cubit.updateTempWorkerHourlyRate(state.tempWorkerData.hourlyRate + 1);
                  }),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(  "إجمالي التكلفة", style: AppTextStyles.fontCairo14DBlackSemiBold),
          RichText(
            text: TextSpan(
              text:
                  "${(state.tempWorkerData.workerCount * state.tempWorkerData.workHours * state.tempWorkerData.hourlyRate * 30).toStringAsFixed(0)}",
              children: [
                TextSpan(
                  text: " ريال",
                  style: AppTextStyles.fontCairo12SemiBlackRegular,
                ),
              ],
            ),
          ),
        ],
      ),
      ],
    );
      },
    );
  }
}
