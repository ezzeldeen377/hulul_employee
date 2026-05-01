import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/custom_bill_card.dart';

class BillsDetails extends StatelessWidget {
  const BillsDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "تفاصيل الفواتير",
                    style: AppTextStyles.fontCairo16DarkBlueRegular,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              CustomBillCard(
                iconPath: AppIcons.waterBill,
                titleText: "مبلغ وايتات المياة",
                controller: state.billsData.waterBillController,
              ),
              SizedBox(height: 16.h),
              CustomBillCard(
                iconPath: AppIcons.electricBill,
                titleText: "مبلغ فواتير الكهرباء والمياة",
                controller: state.billsData.electricityBillController,
              ),
              SizedBox(height: 16.h),
              CustomBillCard(
                iconPath: AppIcons.changeItems,
                titleText: "مبلغ قطع الغيار",
                controller: state.billsData.sparePartsBillController,
              ),
              SizedBox(height: 16.h),
            ],
          ),
        );
      },
    );
  }
}
