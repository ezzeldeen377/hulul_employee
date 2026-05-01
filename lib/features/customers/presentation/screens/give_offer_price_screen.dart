import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/alert_dialog.dart';
import 'package:hulul_employee/features/customers/presentation/cubit/give_offer_price_cubit.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/bills_details.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/create_price_offer_dialog.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/matrial_selection_widget.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/offer_step_indicator.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/select_customer_widget.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/total_price_cost.dart';
import 'package:hulul_employee/features/customers/presentation/widgets/give_offer_price/transportation_andworking_widget.dart';

class GiveOfferPriceScreen extends StatefulWidget {
  const GiveOfferPriceScreen({super.key});

  @override
  State<GiveOfferPriceScreen> createState() => _GiveOfferPriceScreenState();
}

class _GiveOfferPriceScreenState extends State<GiveOfferPriceScreen> {
  int _currentStep = 0;
  final TextEditingController controller = TextEditingController();
  late final PageController _pageController;

  final List<String> steps = ["01", "02", "03", "04", "05"];

  List<Widget> get stepContents => [
    SelectCustomerWidget(controller: controller),
    const MatrialSelectionWidget(),
    TransportationAndworkingWidget(),
    BillsDetails(),
    TotalPriceCost(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GiveOfferPriceCubit(),
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(color: AppColors.deepBlue),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                child: Row(
                  children: [
                    Text(
                      "عروض الاسعار",
                      style: AppTextStyles.fontCairo16WhiteBold,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.white, width: 1),
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(right: 16.r, left: 16.r, top: 20.h),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r),
                    ),
                  ),
                  child: Column(
                    children: [
                      OfferStepIndicator(
                        currentStep: _currentStep,
                        steps: steps,
                      ),
                      SizedBox(height: 20.h),

                      /// Step Content with PageView
                      Expanded(
                        child: PageView(
                          controller: _pageController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: stepContents,
                        ),
                      ),

                      /// Navigation Buttons
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (_currentStep > 0)
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      _currentStep--;
                                    });
                                    _pageController.animateToPage(
                                      _currentStep,
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      curve: Curves.easeInOut,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.white,
                                    side: BorderSide(
                                      color: AppColors.gradientOrangeDark,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      vertical: 14.h,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(40.r),
                                    ),
                                  ),
                                  child: Text(
                                    "السابق",
                                    style: AppTextStyles.fontCairo18WhiteRegular
                                        .copyWith(
                                          color: AppColors.gradientOrangeDark,
                                        ),
                                  ),
                                ),
                              ),
                            if (_currentStep > 0) SizedBox(width: 10.w),
                            Expanded(
                              child: ElevatedButton(
                                onPressed:
                                    (_currentStep == 0 &&
                                            controller.text.isEmpty)
                                        ? null
                                        : () async {
                                          if (_currentStep < steps.length - 1) {
                                            setState(() {
                                              _currentStep++;
                                            });
                                            _pageController.animateToPage(
                                              _currentStep,
                                              duration: const Duration(
                                                milliseconds: 300,
                                              ),
                                              curve: Curves.easeInOut,
                                            );
                                          } else {
                                            await CustomAlertDialog.show(
                                              context: context,
                                              customContent: CreatePriceOfferDialog(),
                                            );
                                          }
                                        },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.gradientOrangeDark,
                                  padding: EdgeInsets.symmetric(vertical: 14.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(40.r),
                                  ),
                                ),
                                child: Text(
                                  _currentStep == steps.length - 1
                                      ? "تأكيد"
                                      : "التالي",
                                  style: AppTextStyles.fontCairo18WhiteRegular,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
