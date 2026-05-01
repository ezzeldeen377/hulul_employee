import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hulul_employee/core/config/global_cubit/language_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/language_state.dart';
import 'package:hulul_employee/core/constants/app_images.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/permissions/permission_handler.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/onboarding/onboarding_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/onboarding/onboarding_state.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  bool _isPageAnimating = false;
  bool isArabic = false;
  @override
  void initState() {
    super.initState();
    // Check for notification permission
    checkAndRequestPermission();
  }

  checkAndRequestPermission() async {
    final permissionHandler = PermissionHandler();
    final isGranted = await permissionHandler.requestPermission(context);

    if (isGranted) {
      Fluttertoast.showToast(
        msg: "تم تفعيل الإشعارات بنجاح",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.primaryOrange,
        textColor: AppColors.white,
      );
    } else {
      Fluttertoast.showToast(
        msg: "لم يتم تفعيل الإشعارات",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.grey,
        textColor: AppColors.white,
      );
    }
  }

  List<_OnboardingPageData> _getPages() {
    return [
      _OnboardingPageData(
        image: 'assets/icons/onboarding_1.svg',
        title: AppStrings.instance.onboardingTitle1,
        subtitle: AppStrings.instance.onboardingSubtitle1,
      ),
      _OnboardingPageData(
        image: 'assets/icons/onboarding_2.svg',
        title: AppStrings.instance.onboardingTitle2,
        subtitle: AppStrings.instance.onboardingSubtitle2,
      ),
      _OnboardingPageData(
        image: 'assets/icons/onboarding_3.svg',
        title: AppStrings.instance.onboardingTitle3,
        subtitle: AppStrings.instance.onboardingSubtitle3,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final pages = _getPages(); // Get fresh page data on each build
    // Use 'pages' instead of '_pages' in the rest of the build method
    return BlocListener<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state.isSuccess) {
          context.pushReplacementNamed(AppRoutes.activeAccount);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          elevation: 0,
          centerTitle: false,
          title: GestureDetector(
            onTap: () async {
              await context.read<LanguageCubit>().changeLanguage(
                isArabic ? LanguageType.arabic : LanguageType.english,
              ); // Change the locale based on the current language selectio

              isArabic = !isArabic;
              setState(() {
                // Add a variable to track current language
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.primaryOrange),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    isArabic
                        ? 'assets/icons/en_icon.svg'
                        : 'assets/icons/ar.svg',
                    width: 24.w,
                    height: 24.h,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    AppStrings.instance.languageCode,
                    style: AppTextStyles.fontNotoSans14DarkBlackBold,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            Image.asset(AppImages.logoRed, height: 100.h, fit: BoxFit.contain),
          ],
          actionsPadding: EdgeInsets.symmetric(horizontal: 10.w),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    context.read<OnboardingCubit>().setPage(index);
                    setState(() {
                      _currentPage = index;
                      _isPageAnimating = true;
                    });
                    // Reset animation flag after animation completes
                    Future.delayed(const Duration(milliseconds: 300), () {
                      if (mounted) {
                        setState(() {
                          _isPageAnimating = false;
                        });
                      }
                    });
                  },
                  itemBuilder: (context, index) {
                    final page = pages[index];
                    return AnimatedOpacity(
                      opacity:
                          (_currentPage == index && !_isPageAnimating)
                              ? 1.0
                              : 0.0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(page.image),
                            SizedBox(height: 40.h),
                            Text(
                              page.title,
                              style: AppTextStyles.fontNotoSans22DarkBlackBold,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              page.subtitle,
                              style: AppTextStyles.fontNotoSans14LightBlueBold,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(pages.length, (index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    width: _currentPage == index ? 24.w : 8.w,
                    height: 8.h,
                    decoration: BoxDecoration(
                      color:
                          _currentPage == index
                              ? AppColors.gradientOrangeDark
                              : AppColors.lightblue,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  );
                }),
              ),
              SizedBox(height: 57.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: BlocBuilder<OnboardingCubit, OnboardingState>(
                  builder: (context, state) {
                    return CustomButton(
                      height: 50.h,
                      text:
                          _currentPage == pages.length - 1
                              ? AppStrings.instance.done
                              : AppStrings.instance.next,
                      isLoading: state.isLoading,
                      onPressed: () async {
                        if (_currentPage < pages.length - 1) {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          context.read<OnboardingCubit>().completeOnboarding();
                        }
                      },
                      gradientColors: AppColors.orangeGradient,
                      isActive: true,
                    );
                  },
                ),
              ),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageData {
  final String image;
  final String title;
  final String subtitle;
  const _OnboardingPageData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
