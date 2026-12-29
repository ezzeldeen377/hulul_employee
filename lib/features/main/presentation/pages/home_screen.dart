import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/global_state.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/utils/role_manager.dart';
import 'package:hulul_employee/core/widgets/custom_home_app_bar.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/home/task_manager_home_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/task_manager_home_screen.dart';
import 'package:hulul_employee/features/worker/presentation/screens/worker_home_screen.dart';
import 'package:hulul_employee/core/di/di.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GlobalCubit, GlobalState>(
      builder: (context, state) {
        final user = state.user;
        
        Widget body;
        if (RoleManager.isOperationsManagement(user)) {
          if (RoleManager.isManagement(user)) {
            // For supervisors, they might want to view the worker list view here or task manager
            body = BlocProvider(
              create: (_) => getIt<TaskManagerHomeCubit>(),
              child: const TaskManagerHomeScreen(),
            );
          } else {
            body = BlocProvider(
              create: (_) => getIt<TaskManagerHomeCubit>(),
              child: const WorkerHomeScreen(),
            );
          }
        } else {
          body = BlocProvider(
            create: (_) => getIt<TaskManagerHomeCubit>(),
            child: const WorkerHomeScreen(),
          );
        }

        // If the body is TaskManagerHomeScreen, it handles its own Scaffold/AppBar
        if (body is TaskManagerHomeScreen || (body is BlocProvider && (body as BlocProvider).child is TaskManagerHomeScreen)) {
          return body;
        }

        return Scaffold(
          appBar: CustomHomeAppBar(user: user),
          backgroundColor: AppColors.background,
          body: body,
        );
      },
    );
  }
}

