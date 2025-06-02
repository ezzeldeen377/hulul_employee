import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/utils/slide_page_route.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/active_account/active_account_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/cubit/reset_password/reset_password_cubit.dart';
import 'package:hulul_employee/features/auth/presentation/pages/active_account_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/create_password_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/edit_profile_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/login_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/onboarding.dart';
import 'package:hulul_employee/features/auth/presentation/pages/reset_password_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/success_verify_screen.dart';
import 'package:hulul_employee/features/auth/presentation/pages/verify_screen.dart';
import 'package:hulul_employee/features/home_screen/presentation/pages/home_screen_page.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Getting arguments passed in while calling Navigator.pushNamed
    final args = settings.arguments;

    switch (settings.name) {
      case AppRoutes.initial:
        return MaterialPageRoute(
          builder:
              (_) =>
                  const Scaffold(body: Center(child: Text('Initial Screen'))),
        );
      case AppRoutes.activeAccount:
        return SlidePageRoute(
          page: BlocProvider(
            create: (_) => ActiveAccountCubit(),
            child: const ActiveAccountScreen(),
          ),
        );
      case AppRoutes.resetPassword:
        return SlidePageRoute(
          page: BlocProvider(
            create: (_) => ResetPasswordCubit(),
            child: const ResetPasswordScreen(),
           )
        );
      case AppRoutes.verify:
        return SlidePageRoute(page: const VerifyScreen());
      case AppRoutes.createPassword:
        return SlidePageRoute(page: const CreatePasswordScreen());
      case AppRoutes.successVerify:
        return SlidePageRoute(page: const SuccessVerifyScreen());
      case AppRoutes.editProfile:
        return SlidePageRoute(page: const EditProfileScreen());
    

      case AppRoutes.login:
        return SlidePageRoute(page: const LoginScreen());
      case AppRoutes.onboarding:
        return SlidePageRoute(page: const Onboarding());
      case AppRoutes.home:
        return SlidePageRoute(page: const HomeScreenPage());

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
