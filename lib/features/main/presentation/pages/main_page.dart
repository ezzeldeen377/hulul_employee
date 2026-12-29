import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';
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

import 'package:hulul_employee/core/utils/role_manager.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  createState() => _MainPage();
}

class _TabItem {
  final Widget screen;
  final String icon;
  final String label;

  _TabItem({required this.screen, required this.icon, required this.label});
}

class _MainPage extends State<MainPage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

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
    return BlocBuilder<GlobalCubit, GlobalState>(
      builder: (context, state) {
        final user = state.user;
        final showFab = RoleManager.canAddTask(user);

        // Dynamically compute tabs based on user module & role
        final List<_TabItem> tabs = [];

        if (RoleManager.isOperationsManagement(user)) {
          if (RoleManager.isManagement(user)) {
            // Supervisor / Manager in Operations Management
            tabs.add(
              _TabItem(
                screen: BlocProvider(
                  create: (_) => getIt<TaskManagerHomeCubit>(),
                  child: const TaskManagerHomeScreen(),
                ),
                icon: AppIcons.home,
                label: AppStrings.instance.home,
              ),
            );
            tabs.add(
              _TabItem(
                screen: const HomeScreen(),
                icon: AppIcons.calender,
                label: AppStrings.instance.calendar,
              ),
            );
            tabs.add(
              _TabItem(
                screen: const CustomersHome(),
                icon: AppIcons.orders,
                label: AppStrings.instance.orders,
              ),
            );
          } else {
            // Worker / Technician in Operations Management
            tabs.add(
              _TabItem(
                screen: const HomeScreen(),
                icon: AppIcons.home,
                label: AppStrings.instance.home,
              ),
            );
          }
        } else {
          // Default fallbacks
          tabs.add(
            _TabItem(
              screen: const HomeScreen(),
              icon: AppIcons.home,
              label: AppStrings.instance.home,
            ),
          );
        }

        // Settings is always available
        tabs.add(
          _TabItem(
            screen: const SettingsScreen(),
            icon: AppIcons.settings,
            label: AppStrings.instance.settings,
          ),
        );

        // Safely bounds check _currentIndex in case tabs count changes dynamically
        final activeIndex = _currentIndex >= tabs.length ? 0 : _currentIndex;

        return Scaffold(
          backgroundColor: AppColors.white,
          body: PageView(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            children: tabs.map((t) => t.screen).toList(),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          extendBody: true,
          floatingActionButton:
              showFab
                  ? GestureDetector(
                    onTap: () => context.pushNamed(AppRoutes.addTask),
                    child: Container(
                      height: 60.w,
                      width: 60.w,
                      padding: EdgeInsets.all(12.r),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.deepOrange,
                      ),
                      child: SvgPicture.asset(
                        AppIcons.fingerPrint,
                        width: 32.w,
                        height: 32.h,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  )
                  : null,
          bottomNavigationBar: BottomAppBar(
            surfaceTintColor: AppColors.background,
            height: 68.h,
            shape: showFab ? const CircularNotchedRectangle() : null,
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
                    for (int i = 0; i < tabs.length; i++) ...[
                      if (showFab && i == 2 && tabs.length > 2)
                        SizedBox(width: 60.w),
                      _buildNavItem(
                        i,
                        tabs[i].icon,
                        tabs[i].label,
                        activeIndex,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(
    int index,
    String iconPath,
    String label,
    int activeIndex,
  ) {
    final isSelected = activeIndex == index;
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
