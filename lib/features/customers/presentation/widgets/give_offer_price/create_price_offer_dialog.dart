import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/custom_rounded_button.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';

class CreatePriceOfferDialog extends StatefulWidget {
  const CreatePriceOfferDialog({super.key});

  @override
  State<CreatePriceOfferDialog> createState() => _CreatePriceOfferDialogState();
}

class _CreatePriceOfferDialogState extends State<CreatePriceOfferDialog> {
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _priceWithTaxController = TextEditingController();
  final TextEditingController _expectedPriceController =
      TextEditingController();
  final TextEditingController _expectedPriceWithTaxController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _priceController.addListener(_updatePriceWithTax);
    _expectedPriceController.addListener(_updateExpectedPriceWithTax);
  }

  void _updatePriceWithTax() {
    final price = double.tryParse(_priceController.text) ?? 0;
    final priceWithTax = price * 1.15; // Add 15% tax
    _priceWithTaxController.text = priceWithTax.toStringAsFixed(0);
  }

  void _updateExpectedPriceWithTax() {
    final price = double.tryParse(_expectedPriceController.text) ?? 0;
    final priceWithTax = price * 1.15; // Add 15% tax
    _expectedPriceWithTaxController.text = priceWithTax.toStringAsFixed(0);
  }

  @override
  void dispose() {
    _priceController.dispose();
    _priceWithTaxController.dispose();
    _expectedPriceController.dispose();
    _expectedPriceWithTaxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("عرض السعر", style: AppTextStyles.fontCairo18DarkBlueMedium),
          SizedBox(height: 16.h),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColors.lighterblue,
            ),
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildTitle("سعر الوحدة غير شامل الضريبة", isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: _priceController,
                  verticalContentPadding: 8,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10.h),
                buildTitle("سعر الوحدة شامل الضريبة ( %15 )", isRequired: true),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: _priceWithTaxController,
                  verticalContentPadding: 8,
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTitle(
                "ادخل السعر المتوقع للوحدة الواحدة غير شامل للضريبة",
                isRequired: true,
              ),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _expectedPriceController,
                verticalContentPadding: 8,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10.h),
              buildTitle("السعر المتوقع للوحدة الواحدة شامل للضريبة"),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _expectedPriceWithTaxController,
                verticalContentPadding: 8,
              ),
              SizedBox(height: 16.h),
              CustomRoundedButton(
                onTap: () {
                  // Handle create button tap
                  InAppNotification.showTopNotification(
                    context,
                    InAppNotification.successStyle("تم انشاء العرض بنجاح"),
                  );
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(AppRoutes.main, (route) => false);
                },
                title: "انشاء",
                textStyle: AppTextStyles.fontCairo16WhiteRegular,
                backgroundColor: AppColors.gradientOrangeDark,
                textColor: AppColors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
