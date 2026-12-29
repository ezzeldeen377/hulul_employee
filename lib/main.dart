import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/config/global_cubit/language_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/language_state.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/di/di.dart';
import 'package:hulul_employee/core/helper/firebase_notification.dart';
import 'package:hulul_employee/core/l10n/app_localizations.dart';
import 'package:hulul_employee/core/routes/app_routes.dart';
import 'package:hulul_employee/core/routes/route_generator.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:hulul_employee/core/services/cache_service.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  configureDependencies();

  final cache = getIt<CacheService>();
  final onboardingDone = await cache.isOnboardingCompleted();
  final hasToken = (await cache.getToken()) != null;
  
  String initialRoute = AppRoutes.onboarding;
  if (hasToken) {
    initialRoute = AppRoutes.main;
  } else if (onboardingDone) {
    initialRoute = AppRoutes.login;
  }

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<LanguageCubit>()),
        BlocProvider(create: (_) => getIt<GlobalCubit>()),
      ],
      child: OverlaySupport.global(child: MyApp(resolvedRoute: initialRoute)),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String resolvedRoute;
  const MyApp({super.key, required this.resolvedRoute});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<LanguageCubit, LanguageState>(
          builder: (context, state) {
            return MaterialApp(
              title: 'Hulul',
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: context.read<LanguageCubit>().currentLocale,
              builder: (context, child) {
                AppStrings.init(context);
                return child!;
              },
              initialRoute: AppRoutes.initial,
              onGenerateInitialRoutes: (initialRouteName) => [
                RouteGenerator.generateRoute(
                  RouteSettings(
                    name: AppRoutes.initial,
                    arguments: resolvedRoute,
                  ),
                ),
              ],
              onGenerateRoute: RouteGenerator.generateRoute,
            );
          },
        );
      },
    );
  }
}
