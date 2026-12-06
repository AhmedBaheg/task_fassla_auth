// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_application_1/core/network/api_interceptor.dart'
    as _i453;
import 'package:flutter_application_1/core/network/dio_client.dart' as _i654;
import 'package:flutter_application_1/features/auth/data/data_source/remote/api_auth_remote_data_source.dart'
    as _i806;
import 'package:flutter_application_1/features/auth/data/data_source/remote/api_auth_remote_data_source_impl.dart'
    as _i623;
import 'package:flutter_application_1/features/auth/data/mapper/user_mapper.dart'
    as _i27;
import 'package:flutter_application_1/features/auth/data/repo/user_repo_impl.dart'
    as _i363;
import 'package:flutter_application_1/features/auth/domain/repo/user_repo.dart'
    as _i320;
import 'package:flutter_application_1/features/auth/domain/use_case/login_use_case.dart'
    as _i927;
import 'package:flutter_application_1/features/auth/presentation/manager/login_bloc.dart'
    as _i95;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i453.ApiInterceptor>(() => _i453.ApiInterceptor());
    gh.lazySingleton<_i27.UserMapper>(() => _i27.UserMapper());
    gh.lazySingleton<_i654.DioClient>(
      () => _i654.DioClient(gh<_i453.ApiInterceptor>()),
    );
    gh.lazySingleton<_i806.ApiAuthRemoteDataSource>(
      () => _i623.ApiAuthRemoteDataSourceImpl(gh<_i654.DioClient>()),
    );
    gh.lazySingleton<_i320.UserRepo>(
      () => _i363.UserRepoImpl(
        userMapper: gh<_i27.UserMapper>(),
        apiAuthRemoteDataSource: gh<_i806.ApiAuthRemoteDataSource>(),
      ),
    );
    gh.factory<_i927.LoginUseCase>(
      () => _i927.LoginUseCase(gh<_i320.UserRepo>()),
    );
    gh.factory<_i95.LoginBloc>(() => _i95.LoginBloc(gh<_i927.LoginUseCase>()));
    return this;
  }
}
