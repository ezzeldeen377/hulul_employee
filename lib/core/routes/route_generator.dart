import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/di/di.dart';
import 'package:hulul_employee/core/utils/slide_page_route.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/active_account/active_account_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/reset_password/reset_password_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/verify/verify_args.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/verify/verify_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/pages/active_account_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/create_password_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/edit_profile_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/login_screen.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/create_password/create_password_args.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/onboarding/onboarding_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/create_password/create_password_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/pages/onboarding.dart';
import 'package:hulul_employee/features/auth/presentation/pages/reset_password_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/success_verify_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/verify_screen.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/change_password/change_password_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/pages/change_password_screen.dart';
import 'package:hulul_employee/features/customers/presentation/screens/add_customer_screen.dart';
import 'package:hulul_employee/features/customers/presentation/screens/customer_list_screen.dart';
import 'package:hulul_employee/features/customers/presentation/screens/edit_customer_screen.dart';
import 'package:hulul_employee/features/customers/presentation/screens/follow_screen.dart';
import 'package:hulul_employee/features/customers/presentation/screens/give_offer_price_screen.dart';
import 'package:hulul_employee/features/customers/presentation/screens/price_offer_list_screen.dart';
import 'package:hulul_employee/features/home_screen/presentation/pages/home_screen_page.dart';
import 'package:hulul_employee/features/main/data/models/task_item_model.dart';
import 'package:hulul_employee/features/main/data/models/task_model.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/assign_task_screen.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/edit_task_details.dart';
import 'package:hulul_employee/features/main/presentation/pages/home_screen.dart';
import 'package:hulul_employee/features/main/presentation/pages/main_page.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/supervoisr_task_details_screen.dart';
import 'package:hulul_employee/features/main/presentation/pages/tab_category_screen.dart';
import 'package:hulul_employee/features/main/presentation/pages/worker_task_details_screen.dart';
import 'package:hulul_employee/features/main/presentation/pages/tasks_screen.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/task_details/task_details_cubit.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/add_task_screen.dart';

import 'package:hulul_employee/features/task_manager/presentation/screens/task_manager_tasks_screen.dart';
import 'package:hulul_employee/features/task_manager/presentation/screens/waitting_task_details_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Getting arguments passed in while calling Navigator.pushNamed
    final args = settings.arguments;

    switch (settings.name) {
      case AppRoutes.initial:
        final targetRoute = args as String? ?? AppRoutes.onboarding;
        return MaterialPageRoute(
          builder: (_) => _RouteRedirect(targetRoute: targetRoute),
        );
      case AppRoutes.activeAccount:
        return SlidePageRoute(
          page: BlocProvider(
            create: (_) => getIt<ActiveAccountCubit>(),
            child: const ActiveAccountScreen(),
          ),
        );
      case AppRoutes.resetPassword:
        return SlidePageRoute(
          page: BlocProvider(
            create: (_) => getIt<ResetPasswordCubit>(),
            child: const ResetPasswordScreen(),
          ),
        );
      case AppRoutes.verify:
        final argsMap = args as Map<String, dynamic>;
        final isFromLogin = argsMap['isFromLogin'] == true;
        
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) {
              final cubit = getIt<VerifyCubit>();
              
              if (isFromLogin) {
                cubit.initFromLogin(
                  nationalId: argsMap['nationalId'],
                  password: argsMap['password'],
                  rememberMe: argsMap['rememberMe'] ?? false,
                );
              } else {
                cubit.init(
                  argsMap['nationalId'], 
                  argsMap['isFromActive'] ?? false,
                  resetToken: argsMap['resetToken'],
                );
              }
              return cubit;
            },
            child: const VerifyScreen(),
          ),
        );
      case AppRoutes.createPassword:
        final createPasswordArgs = args as CreatePasswordArgs;
        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) => getIt<CreatePasswordCubit>()..setInitialData(
                  id: createPasswordArgs.nationalId,
                  isReset: createPasswordArgs.isReset,
                  token: createPasswordArgs.token,
                ),
            child: const CreatePasswordScreen(),
          ),
        );
      case AppRoutes.successVerify:
        final nationalId = (settings.arguments as String?) ?? '';
        return SlidePageRoute(
            page: SuccessVerifyScreen(
          nationalId: nationalId,
        ));
      case AppRoutes.editProfile:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<EditProfileCubit>(),
            child: const EditProfileScreen(),
          ),
        );
      case AppRoutes.changePassword:
        final token = args as String;
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<ChangePasswordCubit>(),
            child: ChangePasswordScreen(token: token),
          ),
        );

      case AppRoutes.login:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case AppRoutes.onboarding:
        return SlidePageRoute(
          page: BlocProvider(
            create: (_) => getIt<OnboardingCubit>(),
            child: const Onboarding(),
          ),
        );
      case AppRoutes.home:
        return SlidePageRoute(page: const HomeScreen());
      case AppRoutes.main:
        return SlidePageRoute(page: const MainPage());
      case AppRoutes.tasksManager:
        final args = settings.arguments as TaskModel;
        return SlidePageRoute(page: TaskManagerTasksScreen(task: args));
      case AppRoutes.customerListScreen:
        return SlidePageRoute(page: CustomerListScreen());
      case AppRoutes.editCustomerScreen:
        return SlidePageRoute(page: EditCustomerScreen());
      case AppRoutes.addCustomerScreen:
        return SlidePageRoute(page: AddCustomerScreen());
      case AppRoutes.follow:
        return SlidePageRoute(page: FollowScreen());
      case AppRoutes.giveOfferPriceScreen:
        return SlidePageRoute(page: GiveOfferPriceScreen());
      case AppRoutes.priceOfferListScreen:
        return SlidePageRoute(page: PriceOfferListScreen());
      case AppRoutes.tasksWorker:
        final args = settings.arguments as TaskModel;
        return SlidePageRoute(page: TasksScreen(task: args));
      case AppRoutes.workerTaskDetails:
        final args = settings.arguments as TaskItemModel;
        return SlidePageRoute(page: WorkerTaskDetailsScreen(taskItem: args));
      case AppRoutes.supervoisrTaskDetails:
        final taskId = args as int;
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<TaskDetailsCubit>(),
            child: SupervoisrTaskDetailsScreen(taskId: taskId),
          ),
        );
      case AppRoutes.waittingTaskDetails:
        final args = settings.arguments as TaskItemModel;
        return SlidePageRoute(page: WaittingTaskDetailsScreen(taskItem: args));
      case AppRoutes.editTaskDetails:
        final args = settings.arguments as TaskItemModel;

        return SlidePageRoute(page: EditTaskDetails(taskItem: args));
      case AppRoutes.assignTask:
        final args = settings.arguments as TaskItemModel;

        return SlidePageRoute(page: AssignTaskScreen());
      case AppRoutes.addTask:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<AddTaskCubit>(),
            child: const AddTaskScreen(),
          ),
        );
      case AppRoutes.taskDetails:
        final taskId = settings.arguments as int;
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<TaskDetailsCubit>(),
            child: SupervoisrTaskDetailsScreen(taskId: taskId),
          ),
        );
      case AppRoutes.categoryDetails:
        final argsMap = settings.arguments as Map<String, dynamic>;
        return SlidePageRoute(
          page: TabCategoryScreen(
            title: argsMap['title'],
            index: argsMap['index'],
          ),
        );

      default:
        // If there is no such named route in the switch statement
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(child: Text('Route ${settings.name} not found')),
              ),
        );
    }
  }
}

/// Immediately redirects to [targetRoute] using pushNamedAndRemoveAll
/// so the '/' initial entry is removed from the navigation stack.
class _RouteRedirect extends StatefulWidget {
  final String targetRoute;
  const _RouteRedirect({required this.targetRoute});

  @override
  State<_RouteRedirect> createState() => _RouteRedirectState();
}

class _RouteRedirectState extends State<_RouteRedirect> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).pushNamedAndRemoveUntil(
        widget.targetRoute,
        (_) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.shrink(),
    );
  }
}
