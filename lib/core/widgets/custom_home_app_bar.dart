import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/features/auth/data/models/login_response.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/menu_bottom_sheet.dart';

class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final UserData? user;

  const CustomHomeAppBar({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 12.w),
        child: CachedNetworkImage(
          imageUrl:
              user?.profilePhotoPath ??
              "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D",
          imageBuilder:
              (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          placeholder:
              (context, url) =>
                  const Center(child: CircularProgressIndicator()),
          errorWidget:
              (context, url, error) => Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.lightestGrey,
                ),
                child: const Icon(Icons.person, color: AppColors.grey),
              ),
        ),
      ),
      centerTitle: false,
      title: Text(
        AppStrings.instance.getGoodMorning(user?.name ?? ""),
        style: AppTextStyles.fontCairo16DarkBlueBold,
      ),
      actions: [
        IconButton(
          style: IconButton.styleFrom(backgroundColor: AppColors.white),
          icon: SvgPicture.asset(AppIcons.menu),
          onPressed:
              () => showCustomBottomSheet(
                context: context,
                child: MenuBottomSheet(),
              ),
        ),
        IconButton(
          style: IconButton.styleFrom(backgroundColor: AppColors.white),
          icon: SvgPicture.asset(AppIcons.notification),
          onPressed: () {},
        ),
      ],
      surfaceTintColor: AppColors.background,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
