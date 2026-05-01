import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/item_imput_card.dart';

class TransportationDetails extends StatelessWidget {
  const TransportationDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
        final cubit = context.read<GiveOfferPriceCubit>();
        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildTitle("عدد الورديات", isRequired: true),
                      SizedBox(height: 20.h),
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
                              if (state.transportationData.shiftsCount > 0) {
                                cubit.updateTransportationShiftsCount(
                                  state.transportationData.shiftsCount - 1,
                                );
                              }
                            }),
                            Expanded(
                              child: Center(
                                child: Text(
                                  '${state.transportationData.shiftsCount}',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),
                            ),
                            quantityButton('+', () {
                              cubit.updateTransportationShiftsCount(
                                state.transportationData.shiftsCount + 1,
                              );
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
                      buildTitle(
                        "تكلفة النقل للوردية الواحدة شهريا",
                        isRequired: true,
                      ),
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
                              if (state.transportationData.shiftCost > 0) {
                                cubit.updateTransportationShiftCost(
                                  state.transportationData.shiftCost - 100,
                                );
                              }
                            }),
                            Expanded(
                              child: Center(
                                child: Text(
                                  '${state.transportationData.shiftCost.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),
                            ),
                            quantityButton('+', () {
                              cubit.updateTransportationShiftCost(
                                state.transportationData.shiftCost + 100,
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "إجمالي تكلفة النقل شهريا",
                  style: AppTextStyles.fontCairo14DBlackSemiBold,
                ),
                Text(
                  "${(state.transportationData.shiftsCount * state.transportationData.shiftCost).toStringAsFixed(0)} ريال",
                  style: AppTextStyles.fontCairo14DBlackSemiBold,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
