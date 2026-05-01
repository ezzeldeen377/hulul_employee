import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/di/di.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/features/customers/presentation/screens/customers_home.dart';
import 'package:hulul_employee/features/main/presentation/pages/home_screen.dart';
import 'package:hulul_employee/features/settings/pages/settings_screen.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/home/task_manager_home_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/task_manager_home_screen.dart';
import 'package:lottie/lottie.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    BlocProvider(
      create: (_) => getIt<TaskManagerHomeCubit>(),
      child: const TaskManagerHomeScreen(),
    ),
    HomeScreen(),
    CustomersHome(),
    SettingsScreen(),
  ];
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    AppStrings.init(context);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onItemTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: _screens,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      extendBody: true,
      floatingActionButton: GestureDetector(
        onTap: () => context.pushNamed(AppRoutes.addTask),
        child: Container(
          height: 60.w,
          width: 60.w,
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.deepOrange, // customize
          ),
          child: SvgPicture.asset(
            AppIcons.fingerPrint,
            width: 32.w,
            height: 32.h,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        surfaceTintColor: AppColors.background,
        height: 68.h,
        shape: const CircularNotchedRectangle(),
        notchMargin: 12.r,
        color: AppColors.background,
        elevation: 0,
        child: GestureDetector(
          onTap: () {},
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            height: 70.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _buildNavItem(0, AppIcons.home, AppStrings.instance.home),
                _buildNavItem(
                  1,
                  AppIcons.calender,
                  AppStrings.instance.calendar,
                ),
                SizedBox(width: 60.w), // space for FAB
                _buildNavItem(2, AppIcons.orders, AppStrings.instance.orders),
                _buildNavItem(
                  3,
                  AppIcons.settings,
                  AppStrings.instance.settings,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            iconPath,
            width: isSelected ? 28.w : 24.w,
            height: isSelected ? 28.h : 24.h,
            colorFilter: ColorFilter.mode(
              isSelected ? Colors.red : Colors.grey,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.red : Colors.grey,
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
