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

import '../../features/auth/data/data_source/auth_data_source.dart' as _i364;
import '../../features/auth/data/data_source/auth_data_source_impl.dart'
    as _i985;
import '../../features/auth/data/repository/auth_repository_impl.dart' as _i409;
import '../../features/auth/domain/repository/auth_repository.dart' as _i961;
import '../../features/auth/domain/use_cases/forgot_password_use_case.dart'
    as _i897;
import '../../features/auth/domain/use_cases/login_use_case.dart' as _i1038;
import '../../features/auth/domain/use_cases/logout_use_case.dart' as _i698;
import '../../features/auth/domain/use_cases/register_use_case.dart' as _i1010;
import '../../features/auth/domain/use_cases/reset_password_use_case.dart'
    as _i169;
import '../../features/auth/domain/use_cases/verify_email_use_case.dart'
    as _i421;
import '../../features/auth/presentation/cubit/auth_cubit.dart' as _i117;
import '../../features/profile/data/data_source/profile_data_source.dart'
    as _i519;
import '../../features/profile/data/data_source/profile_data_source_impl.dart'
    as _i853;
import '../../features/profile/data/repository/profile_repository_impl.dart'
    as _i309;
import '../../features/profile/domain/repository/profile_repository.dart'
    as _i364;
import '../../features/profile/domain/use_cases/get_profile_use_case.dart'
    as _i110;
import '../../features/profile/presentation/cubit/profile_cubit.dart' as _i36;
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
    gh.lazySingleton<_i519.ProfileDataSource>(
      () => _i853.ProfileDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i364.ProfileRepository>(
      () => _i309.ProfileRepositoryImpl(gh<_i519.ProfileDataSource>()),
    );
    gh.singleton<_i110.GetProfileUseCase>(
      () => _i110.GetProfileUseCase(gh<_i364.ProfileRepository>()),
    );
    gh.singleton<_i36.ProfileCubit>(
      () => _i36.ProfileCubit(gh<_i110.GetProfileUseCase>()),
    );
    gh.lazySingleton<_i364.AuthDataSource>(
      () => _i985.AuthDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i961.AuthRepository>(
      () => _i409.AuthRepositoryImpl(
        gh<_i364.AuthDataSource>(),
        gh<_i619.SecureStorage>(),
      ),
    );
    gh.singleton<_i897.ForgotPasswordUseCase>(
      () => _i897.ForgotPasswordUseCase(gh<_i961.AuthRepository>()),
    );
    gh.singleton<_i1038.LoginUseCase>(
      () => _i1038.LoginUseCase(gh<_i961.AuthRepository>()),
    );
    gh.singleton<_i698.LogoutUseCase>(
      () => _i698.LogoutUseCase(gh<_i961.AuthRepository>()),
    );
    gh.singleton<_i1010.RegisterUseCase>(
      () => _i1010.RegisterUseCase(gh<_i961.AuthRepository>()),
    );
    gh.singleton<_i169.ResetPasswordUseCase>(
      () => _i169.ResetPasswordUseCase(gh<_i961.AuthRepository>()),
    );
    gh.singleton<_i421.VerifyEmailUseCase>(
      () => _i421.VerifyEmailUseCase(gh<_i961.AuthRepository>()),
    );
    gh.singleton<_i117.AuthCubit>(
      () => _i117.AuthCubit(
        gh<_i1010.RegisterUseCase>(),
        gh<_i421.VerifyEmailUseCase>(),
        gh<_i1038.LoginUseCase>(),
        gh<_i897.ForgotPasswordUseCase>(),
        gh<_i169.ResetPasswordUseCase>(),
        gh<_i698.LogoutUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
