// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/datasources/auth_remote_data_source.dart'
    as _i107;
import '../../features/auth/data/repositories/auth_repository.dart' as _i573;
import '../../features/auth/presentation/cubit/active_account/active_account_cubit.dart'
    as _i215;
import '../../features/auth/presentation/cubit/change_password/change_password_cubit.dart'
    as _i243;
import '../../features/auth/presentation/cubit/create_password/create_password_cubit.dart'
    as _i104;
import '../../features/auth/presentation/cubit/edit_profile/edit_profile_cubit.dart'
    as _i687;
import '../../features/auth/presentation/cubit/login/login_cubit.dart' as _i264;
import '../../features/auth/presentation/cubit/onboarding/onboarding_cubit.dart'
    as _i621;
import '../../features/auth/presentation/cubit/reset_password/reset_password_cubit.dart'
    as _i260;
import '../../features/auth/presentation/cubit/verify/verify_cubit.dart'
    as _i1054;
import '../../features/main/data/datasources/main_remote_data_source.dart'
    as _i584;
import '../../features/main/data/repositories/main_repository.dart' as _i1027;
import '../../features/main/presentation/cubit/attendance/attendance_cubit.dart'
    as _i731;
import '../../features/main/presentation/cubit/bank_account/bank_account_cubit.dart'
    as _i469;
import '../../features/main/presentation/cubit/working_time/working_time_cubit.dart'
    as _i1034;
import '../../features/task_manager/data/datasources/task_manager_remote_data_source.dart'
    as _i455;
import '../../features/task_manager/data/repositories/task_manager_repository.dart'
    as _i133;
import '../../features/task_manager/presentation/cubit/add_task/add_task_cubit.dart'
    as _i60;
import '../../features/task_manager/presentation/cubit/home/task_manager_home_cubit.dart'
    as _i962;
import '../../features/task_manager/presentation/cubit/task_details/task_details_cubit.dart'
    as _i873;
import '../../features/task_manager/presentation/cubit/tasks/task_manager_tasks_cubit.dart'
    as _i819;
import '../config/global_cubit/global_cubit.dart' as _i577;
import '../config/global_cubit/language_cubit.dart' as _i370;
import '../services/cache_service.dart' as _i717;
import '../services/network_services.dart' as _i642;
import 'di_module.dart' as _i211;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final diModule = _$DiModule();
    gh.singleton<_i642.NetworkServices>(() => _i642.NetworkServices());
    gh.singleton<_i717.CacheService>(() => _i717.CacheService());
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => diModule.storage);
    gh.factory<_i107.AuthRemoteDataSource>(
      () => _i107.AuthRemoteDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i455.TaskManagerRemoteDataSource>(
      () => _i455.TaskManagerRemoteDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i584.MainRemoteDataSource>(
      () => _i584.MainRemoteDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.lazySingleton<_i370.LanguageCubit>(
      () => _i370.LanguageCubit(gh<_i558.FlutterSecureStorage>()),
    );
    gh.factory<_i1027.MainRepository>(
      () => _i1027.MainRepositoryImpl(
        dataSource: gh<_i584.MainRemoteDataSource>(),
      ),
    );
    gh.factory<_i469.BankAccountCubit>(
      () => _i469.BankAccountCubit(gh<_i1027.MainRepository>()),
    );
    gh.factory<_i1034.WorkingTimeCubit>(
      () => _i1034.WorkingTimeCubit(gh<_i1027.MainRepository>()),
    );
    gh.factory<_i573.AuthRepository>(
      () => _i573.AuthRepositoryImpl(
        dataSource: gh<_i107.AuthRemoteDataSource>(),
      ),
    );
    gh.factory<_i621.OnboardingCubit>(
      () => _i621.OnboardingCubit(gh<_i717.CacheService>()),
    );
    gh.factory<_i260.ResetPasswordCubit>(
      () => _i260.ResetPasswordCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i1054.VerifyCubit>(
      () => _i1054.VerifyCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i104.CreatePasswordCubit>(
      () => _i104.CreatePasswordCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i215.ActiveAccountCubit>(
      () => _i215.ActiveAccountCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i264.LoginCubit>(
      () => _i264.LoginCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i133.TaskManagerRepository>(
      () => _i133.TaskManagerRepositoryImpl(
        dataSource: gh<_i455.TaskManagerRemoteDataSource>(),
      ),
    );
    gh.factory<_i243.ChangePasswordCubit>(
      () => _i243.ChangePasswordCubit(gh<_i573.AuthRepository>()),
    );
    gh.lazySingleton<_i577.GlobalCubit>(
      () => _i577.GlobalCubit(
        gh<_i717.CacheService>(),
        gh<_i573.AuthRepository>(),
      ),
    );
    gh.factory<_i962.TaskManagerHomeCubit>(
      () => _i962.TaskManagerHomeCubit(gh<_i133.TaskManagerRepository>()),
    );
    gh.factory<_i819.TaskManagerTasksCubit>(
      () => _i819.TaskManagerTasksCubit(gh<_i133.TaskManagerRepository>()),
    );
    gh.factory<_i60.AddTaskCubit>(
      () => _i60.AddTaskCubit(gh<_i133.TaskManagerRepository>()),
    );
    gh.factory<_i873.TaskDetailsCubit>(
      () => _i873.TaskDetailsCubit(
        gh<_i133.TaskManagerRepository>(),
        gh<_i577.GlobalCubit>(),
      ),
    );
    gh.factory<_i687.EditProfileCubit>(
      () => _i687.EditProfileCubit(
        gh<_i573.AuthRepository>(),
        gh<_i577.GlobalCubit>(),
      ),
    );
    gh.factory<_i731.AttendanceCubit>(
      () => _i731.AttendanceCubit(
        gh<_i1027.MainRepository>(),
        gh<_i577.GlobalCubit>(),
      ),
    );
    return this;
  }
}

class _$DiModule extends _i211.DiModule {}
