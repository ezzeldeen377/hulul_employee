import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/api_constants.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/core/widgets/custom_home_app_bar.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/customers/presentation/screens/customers_home.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/menu_bottom_sheet.dart';
import 'package:hulul_employee/features/main/presentation/widgets/home_screen/task_card_widget.dart';
import 'package:hulul_employee/features/task_manager/presentation/widgets/home/waiting_task_item_widget.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/task_manager_home_screen.dart';
import 'package:hulul_employee/features/worker/presentation/screens/worker_home_screen.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GlobalCubit, GlobalState>(
      builder: (context, state) {
        final user = state.user;
        return Scaffold(
          appBar: CustomHomeAppBar(user: user),
          backgroundColor: AppColors.background,
          body: const WorkerHomeScreen(),
        );
      },
    );
  }
}
