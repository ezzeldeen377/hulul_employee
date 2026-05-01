import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/item_imput_card.dart';

class SupervisionContent extends StatelessWidget {
  const SupervisionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
        final cubit = context.read<GiveOfferPriceCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTitle("التكلفة السنوية للإشراف", isRequired: true),
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  quantityButton('-', () {
                    if (state.supervisionData.yearlyCost > 0) {
                      cubit.updateSupervisionShiftsCount(
                        state.supervisionData.yearlyCost - 100,
                      );
                    }
                  }),
                  Expanded(
                    child: Center(
                      child: Text(
                        '${state.supervisionData.yearlyCost}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ),
                  quantityButton('+', () {
                    cubit.updateSupervisionShiftsCount(
                      state.supervisionData.yearlyCost + 100,
                    );
                  }),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
