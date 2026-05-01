import 'dart:math' as math;

import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/theme/font_weight_helper.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_expansion_widget.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/item_imput_card.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/fixed_workers_content.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/summary_content.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/supervision_content.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/temp_workers_content.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/transportation_details.dart';

class TransportationAndworkingWidget extends StatelessWidget {
  const TransportationAndworkingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
        final cubit = context.read<GiveOfferPriceCubit>();
        
        return SingleChildScrollView(
          child: Column(
            children: [
              // Title & Add Button
              Row(
                children: [
                  Text(
                    "تفاصيل الخامات الشهرية",
                    style: AppTextStyles.fontCairo16DarkBlueRegular,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              CustomExpansionWidget(
                initiallyExpanded: false,
                title: Text(
                  "ملخص شامل لتكاليف العمالة والنقل",
                  style: AppTextStyles.fontCairo14DBlackSemiBold,
                ),
                content: SummaryContent(),
              ),
              SizedBox(height: 16.h),
              CustomExpansionWidget(
                initiallyExpanded: false,
                contentBorderRadius: 25,
                title: Row(
                  children: [
                    Checkbox(
                      value: state.tempWorkerData.isSelected,
                      onChanged: (value) {
                        cubit.updateTempWorkerSelection(value ?? false);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      fillColor: MaterialStateProperty.resolveWith((states) {
                        if (states.contains(MaterialState.selected)) {
                          return AppColors.green;
                        }
                        return Colors.white;
                      }),
                      side: BorderSide(color: AppColors.green, width: 1.5),
                    ),
                    Text(
                     "العمالة المؤقتة",
                      style: AppTextStyles.fontCairo14DBlackSemiBold,
                    ),
                  ],
                ),
                content: TempWorkersContent(),
              ),
              SizedBox(height: 16.h),
              CustomExpansionWidget(
                initiallyExpanded: false,
                contentBorderRadius: 25,
                title: Row(
                  children: [
                    Checkbox(
                      value: state.fixedWorkerData.isSelected,
                      onChanged: (value) {
                        cubit.updateFixedWorkerSelection(value ?? false);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      fillColor: MaterialStateProperty.resolveWith((states) {
                        if (states.contains(MaterialState.selected)) {
                          return AppColors.green;
                        }
                        return Colors.white;
                      }),
                      side: BorderSide(color: AppColors.green, width: 1.5),
                    ),
                    Text(
                    "العمالة الثابتة",
                      style: AppTextStyles.fontCairo14DBlackSemiBold,
                    ),
                  ],
                ),
                content: FixedWorkersContent(),
              ),
              SizedBox(height: 16.h),
              CustomExpansionWidget(
                initiallyExpanded: false,
                contentBorderRadius: 25,
                title: Row(
                  children: [
                    Checkbox(
                      value: state.transportationData.isSelected,
                      onChanged: (value) {
                        cubit.updateTransportationSelection(value ?? false);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      fillColor: MaterialStateProperty.resolveWith((states) {
                        if (states.contains(MaterialState.selected)) {
                          return AppColors.green;
                        }
                        return Colors.white;
                      }),
                      side: BorderSide(color: AppColors.green, width: 1.5),
                    ),
                    Text(
                    "تفاصيل النقل",
                      style: AppTextStyles.fontCairo14DBlackSemiBold,
                    ),
                  ],
                ),
                content: TransportationDetails(),
              ),
              SizedBox(height: 16.h),
              CustomExpansionWidget(
                initiallyExpanded: false,
                contentBorderRadius: 25,
                title: Row(
                  children: [
                    Checkbox(
                      value: state.supervisionData.isSelected,
                      onChanged: (value) {
                        cubit.updateSupervisionSelection(value ?? false);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      fillColor: MaterialStateProperty.resolveWith((states) {
                        if (states.contains(MaterialState.selected)) {
                          return AppColors.green;
                        }
                        return Colors.white;
                      }),
                      side: BorderSide(color: AppColors.green, width: 1.5),
                    ),
                    Text(
                   "تفاصيل الإشراف",
                      style: AppTextStyles.fontCairo14DBlackSemiBold,
                    ),
                  ],
                ),
                content: SupervisionContent(),
              ),
            ],
          ),
        );
      },
    );
  }

 
 
  

 

 
}

Widget quantityButton(String label, VoidCallback onPressed) {
  return InkWell(
    onTap: onPressed,
    child: Container(
      width: 30.w,
      height: 30.h,
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}
