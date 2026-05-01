import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/language_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/language_state.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/settings/widgets/choose_language_bottom_sheet.dart';
import 'package:hulul_employee/features/settings/widgets/confirm_logout_dialog.dart';
import 'package:hulul_employee/features/settings/widgets/day_night_switch.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GlobalCubit, GlobalState>(
      builder: (context, state) {
        final user = state.user;
        return Scaffold(
          backgroundColor: AppColors.white,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                SizedBox(height: 40.h),
                Row(
                  children: [
                    const Spacer(),
                    Text(
                      AppStrings.instance.settings,
                      style: AppTextStyles.fontCairo18DarkBlueMedium,
                    ),
                    const Spacer(),
                  ],
                ),
                SizedBox(height: 24.h),
                CachedNetworkImage(
                  imageUrl:
                      user?.profilePhotoPath ??
                      "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D",
                  imageBuilder:
                      (context, imageProvider) => CircleAvatar(
                        radius: 50.r,
                        backgroundImage: imageProvider,
                      ),
                  placeholder:
                      (context, url) => CircleAvatar(
                        radius: 50.r,
                        backgroundColor: AppColors.lightestGrey,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                  errorWidget:
                      (context, url, error) => CircleAvatar(
                        radius: 50.r,
                        backgroundColor: AppColors.lightestGrey,
                        child: Icon(
                          Icons.person,
                          size: 50.r,
                          color: AppColors.grey,
                        ),
                      ),
                ),
                SizedBox(height: 8.h),
                Text(
                  user?.name ?? "",
                  style: AppTextStyles.fontCairo24DarkBlueBold,
                ),
                Text(
                  user?.module ?? "",
                  style: AppTextStyles.fontCairo16DeepBlueGreyRegular,
                ),
                SizedBox(height: 16.h),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.user,
                  backgroundColor: AppColors.lighterblue,
                  title: AppStrings.instance.editProfileTitle,
                  onTap: () {
                    context.pushNamed(AppRoutes.editProfile);
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.language,
                  backgroundColor: AppColors.lightPink,
                  title: AppStrings.instance.language,
                  value:
                      context.read<LanguageCubit>().state.currentLanguage ==
                              LanguageType.arabic
                          ? AppStrings.instance.arabic
                          : AppStrings.instance.english,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (_) => ChooseLanguageBottomSheet(),
                    );
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.fingerPrint,
                  backgroundColor: AppColors.lightPurple,
                  forgroundColor: const Color(0xff8000FF),
                  title: AppStrings.instance.changeFingerPrint,
                  onTap: () {},
                ),
                // Divider(color: AppColors.lightGrey, thickness: 1),
                // _buildThemeToggle(),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.password,
                  backgroundColor: AppColors.lightestBlue,
                  title: AppStrings.instance.changePassword,
                  onTap: () {
                    context.pushNamed(
                      AppRoutes.changePassword,
                      arguments: state.token ?? '',
                    );
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder:
                            (context) => ConfirmLogoutDialog(
                              onConfirm: () {
                                context.read<GlobalCubit>().logout();
                                context.pushNamedAndRemoveAll(AppRoutes.login);
                              },
                            ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: 13.h,
                        horizontal: 16.w,
                      ),
                      backgroundColor: AppColors.gradientOrangeLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppStrings.instance.logout,
                          style: AppTextStyles.fontCairo16WhiteRegular,
                        ),
                        SizedBox(width: 10.w),
                        SvgPicture.asset('assets/icons/logout.svg'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSettingItem({
    required String icon,
    required String title,
    required Color backgroundColor,
    Color? forgroundColor,
    String? value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: backgroundColor,
              ),
              child: SvgPicture.asset(
                icon,
                colorFilter:
                    forgroundColor != null
                        ? ColorFilter.mode(forgroundColor, BlendMode.srcIn)
                        : null,
              ),
            ),
            SizedBox(width: 12.w),
            Text(title, style: AppTextStyles.fontCairo16DeepBlueGreyRegular),
            const Spacer(),
            if (value != null) ...[
              Text(value, style: AppTextStyles.fontCairo12TextGreyRegular),
              SizedBox(width: 16.w),
            ],
            CircleAvatar(
              backgroundColor: AppColors.lighterGrey,
              radius: 16.r,
              child: Icon(
                Icons.arrow_forward_ios,
                size: 16.r,
                color: AppColors.darkBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeToggle() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightGrey,
            ),
            child: SvgPicture.asset(AppIcons.mode),
          ),
          SizedBox(width: 12.w),
          Text(
            AppStrings.instance.changeMode,
            style: AppTextStyles.fontCairo16DeepBlueGreyRegular,
          ),
          const Spacer(),
          DayNightSwitch(initialValue: true, onChanged: (value) {}),
        ],
      ),
    );
  }
}
