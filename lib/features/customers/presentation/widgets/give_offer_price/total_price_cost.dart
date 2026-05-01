import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';

class TotalPriceCost extends StatelessWidget {
  const TotalPriceCost({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
        final totalMaterialsCost = state.totalCost;
        final totalLaborTransportCost = state.totalLaborTransportCost;
        final totalBillsCost = state.billsData.totalBills;
        final totalBeforeAdmin =
            totalMaterialsCost + totalLaborTransportCost + totalBillsCost;
        final adminPercentage = 0.05; // 5%
        final taxPercentage = 0.15; // 15%
        final adminCost = totalBeforeAdmin * adminPercentage;
        final totalWithAdmin = totalBeforeAdmin + adminCost;
        final totalWithTax = totalWithAdmin * (1 + taxPercentage);
        final unitsCount = 20; // You might want to make this configurable
        final unitPriceWithoutTax = totalWithAdmin / unitsCount;
        final unitPriceWithTax = totalWithTax / unitsCount;

        return Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'إجمالي التكاليف للمشروع',
                style: AppTextStyles.fontCairo18BlackSemiBold,
              ),
              SizedBox(height: 16.h),
              _buildCostRow('اجمالي تكلفة الخامات', totalMaterialsCost),
              _buildCostRow('اجمالي العمالة و النقل', totalLaborTransportCost),
              _buildCostRow(
                'تكلفة (الكهرباء والمياة+قطع الغيار)',
                totalBillsCost,
              ),
              _buildCostRow('التكلفة الإجمالية للفواتير:', totalBillsCost),
              _buildCostRow(
                'إجمالي التكاليف قبل المصاريف الإدارية:',
                totalBeforeAdmin,
              ),
              _buildCostRow(
                'إجمالي التكاليف بعد المصاريف الإدارية(5%):',
                totalWithAdmin,
              ),
              _buildCostRow('الإجمالي شامل الضريبة(15%):', totalWithTax),
              _buildCostRow(
                'عدد الوحدات:',
                unitsCount.toDouble(),
                suffix: 'وحدة',
              ),
              _buildCostRow(
                'سعر الوحدة غير شامل الضريبة(15%):',
                unitPriceWithoutTax,
              ),
              _buildCostRow('سعر الوحدة شامل الضريبة:', unitPriceWithTax),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCostRow(String label, double value, {String suffix = 'ريال'}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.fontCairo12SemiBlackRegular),
          Text.rich(
            TextSpan(
              text: value.toStringAsFixed(0),
              style: AppTextStyles.fontCairo16BlackBold,
              children: [
                TextSpan(
                  text: ' $suffix',
                  style: AppTextStyles.fontCairo14DBlackSemiBold,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
