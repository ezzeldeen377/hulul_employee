import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/theme/font_weight_helper.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_state.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/item_imput_card.dart';

class MatrialSelectionWidget extends StatelessWidget {
  const MatrialSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GiveOfferPriceCubit, GiveOfferPriceState>(
      builder: (context, state) {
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
                  const Spacer(),
                  TextButton(
                    onPressed:
                        () =>
                            context.read<GiveOfferPriceCubit>().addItem(),
                    child: Text(
                      "اضافة عنصر",
                      style: AppTextStyles.fontCairo14GreyRegular.copyWith(
                        color: AppColors.greenSuccess,
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
    
              // Summary
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 13.h,
                  horizontal: 10.w,
                ),
                color: AppColors.background,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "التكلفة الكلية للخامات",
                      style: AppTextStyles.fontCairo14DBlackSemiBold,
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.totalCost),
                        SizedBox(width: 10.w),
                        Text(
                          "اجمالي تكلفة الخامات",
                          style: AppTextStyles.fontCairo12SemiBlackRegular,
                        ),
                        const Spacer(),
                        RichText(
                          text: TextSpan(
                            text: state.totalCost.toStringAsFixed(2),
                            style: AppTextStyles.fontCairo16BlackBold,
                            children: [
                              TextSpan(
                                text: " ريال",
                                style:
                                    AppTextStyles.fontCairo12SemiBlackRegular,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.worker),
                        SizedBox(width: 10.w),
                        Text(
                          "عدد الخامات المختاره",
                          style: AppTextStyles.fontCairo12SemiBlackRegular,
                        ),
                        const Spacer(),
                        RichText(
                          text: TextSpan(
                            text: state.selectedCount.toString(),
                            style: AppTextStyles.fontCairo16BlackBold,
                            children: [
                              TextSpan(
                                text: " عنصر",
                                style:
                                    AppTextStyles.fontCairo12SemiBlackRegular,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18.h),
    
              // Items List
              ...state.items.map(
                (item) => Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: ItemInputCard(
                    isSelected: item.isSelected,
                    onSelectedChanged: (value) {
                      context
                          .read<GiveOfferPriceCubit>()
                          .updateItemSelection(item, value);
                    },
                    onDecrement: () {
                      context
                          .read<GiveOfferPriceCubit>()
                          .decrementItemQuantity(item);
                    },
                    onIncrement: () {
                      context
                          .read<GiveOfferPriceCubit>()
                          .incrementItemQuantity(item);
                    },
                    onDelete: () {
                      context.read<GiveOfferPriceCubit>().deleteItem(item);
                    },
                    onSave: () {},
                    quantity: item.quantity,
                    nameController: item.nameController,
                    priceController: item.priceController,
                    totalController: item.totalController,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
