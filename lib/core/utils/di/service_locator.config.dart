// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../../features/auth/data/data_source/auth_data_source.dart' as _i606;
import '../../../features/auth/data/data_source/auth_data_source_impl.dart'
    as _i105;
import '../../../features/auth/data/repository/auth_repository_impl.dart'
    as _i67;
import '../../../features/auth/domain/repository/auth_repository.dart' as _i754;
import '../../../features/auth/domain/use_cases/forgot_password_use_case.dart'
    as _i809;
import '../../../features/auth/domain/use_cases/login_use_case.dart' as _i933;
import '../../../features/auth/domain/use_cases/logout_use_case.dart' as _i1053;
import '../../../features/auth/domain/use_cases/register_use_case.dart' as _i99;
import '../../../features/auth/domain/use_cases/reset_password_use_case.dart'
    as _i107;
import '../../../features/auth/domain/use_cases/social_login_use_case.dart'
    as _i372;
import '../../../features/auth/domain/use_cases/verify_email_use_case.dart'
    as _i554;
import '../../../features/auth/presentation/cubit/auth_cubit.dart' as _i1066;
import '../../../features/home/data/data_source/home_data_source.dart' as _i859;
import '../../../features/home/data/data_source/home_data_source_impl.dart'
    as _i732;
import '../../../features/home/data/repository/home_repository_impl.dart'
    as _i152;
import '../../../features/home/domain/repository/home_repository.dart'
    as _i1023;
import '../../../features/home/domain/use_cases/delete_user_use_case.dart'
    as _i987;
import '../../../features/home/domain/use_cases/get_report_use_case.dart'
    as _i892;
import '../../../features/home/domain/use_cases/get_stats_use_case.dart'
    as _i434;
import '../../../features/home/domain/use_cases/get_user_ban_status_use_case.dart'
    as _i199;
import '../../../features/home/domain/use_cases/get_users_use_case.dart'
    as _i466;
import '../../../features/home/presentation/cubit/home_cubit.dart' as _i893;
import '../../../features/profile/data/data_source/profile_data_source.dart'
    as _i28;
import '../../../features/profile/data/data_source/profile_data_source_impl.dart'
    as _i525;
import '../../../features/profile/data/repository/profile_repository_impl.dart'
    as _i234;
import '../../../features/profile/domain/repository/profile_repository.dart'
    as _i550;
import '../../../features/profile/domain/use_cases/get_profile_use_case.dart'
    as _i1049;
import '../../../features/profile/presentation/cubit/profile_cubit.dart'
    as _i147;
import '../storage/secure_storage.dart' as _i619;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i619.SecureStorage>(() => _i619.SecureStorage());
    gh.lazySingleton<_i28.ProfileDataSource>(
      () => _i525.ProfileDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i550.ProfileRepository>(
      () => _i234.ProfileRepositoryImpl(gh<_i28.ProfileDataSource>()),
    );
    gh.lazySingleton<_i859.HomeDataSource>(
      () => _i732.HomeDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.singleton<_i1049.GetProfileUseCase>(
      () => _i1049.GetProfileUseCase(gh<_i550.ProfileRepository>()),
    );
    gh.factory<_i147.ProfileCubit>(
      () => _i147.ProfileCubit(gh<_i1049.GetProfileUseCase>()),
    );
    gh.lazySingleton<_i606.AuthDataSource>(
      () => _i105.AuthDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1023.HomeRepository>(
      () => _i152.HomeRepositoryImpl(gh<_i859.HomeDataSource>()),
    );
    gh.lazySingleton<_i754.AuthRepository>(
      () => _i67.AuthRepositoryImpl(
        gh<_i606.AuthDataSource>(),
        gh<_i619.SecureStorage>(),
      ),
    );
    gh.singleton<_i987.DeleteUserUseCase>(
      () => _i987.DeleteUserUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.singleton<_i892.GetReportUseCase>(
      () => _i892.GetReportUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.singleton<_i434.GetStatsUseCase>(
      () => _i434.GetStatsUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.singleton<_i199.GetUserBanStatusUseCase>(
      () => _i199.GetUserBanStatusUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.singleton<_i466.GetUsersUseCase>(
      () => _i466.GetUsersUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.singleton<_i809.ForgotPasswordUseCase>(
      () => _i809.ForgotPasswordUseCase(gh<_i754.AuthRepository>()),
    );
    gh.singleton<_i933.LoginUseCase>(
      () => _i933.LoginUseCase(gh<_i754.AuthRepository>()),
    );
    gh.singleton<_i1053.LogoutUseCase>(
      () => _i1053.LogoutUseCase(gh<_i754.AuthRepository>()),
    );
    gh.singleton<_i99.RegisterUseCase>(
      () => _i99.RegisterUseCase(gh<_i754.AuthRepository>()),
    );
    gh.singleton<_i107.ResetPasswordUseCase>(
      () => _i107.ResetPasswordUseCase(gh<_i754.AuthRepository>()),
    );
    gh.singleton<_i372.SocialLoginUseCase>(
      () => _i372.SocialLoginUseCase(gh<_i754.AuthRepository>()),
    );
    gh.singleton<_i554.VerifyEmailUseCase>(
      () => _i554.VerifyEmailUseCase(gh<_i754.AuthRepository>()),
    );
    gh.singleton<_i1066.AuthCubit>(
      () => _i1066.AuthCubit(
        gh<_i99.RegisterUseCase>(),
        gh<_i554.VerifyEmailUseCase>(),
        gh<_i933.LoginUseCase>(),
        gh<_i809.ForgotPasswordUseCase>(),
        gh<_i107.ResetPasswordUseCase>(),
        gh<_i1053.LogoutUseCase>(),
        gh<_i372.SocialLoginUseCase>(),
      ),
    );
    gh.factory<_i893.HomeCubit>(
      () => _i893.HomeCubit(
        gh<_i466.GetUsersUseCase>(),
        gh<_i199.GetUserBanStatusUseCase>(),
        gh<_i987.DeleteUserUseCase>(),
        gh<_i434.GetStatsUseCase>(),
        gh<_i892.GetReportUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
