import 'package:flutter_application_1/core/result/result.dart';
import 'package:flutter_application_1/features/auth/data/data_source/remote/api_auth_remote_data_source.dart';
import 'package:flutter_application_1/features/auth/domain/entity/user_entity.dart';
import 'package:flutter_application_1/features/auth/domain/repo/user_repo.dart';
import 'package:injectable/injectable.dart';

import '../mapper/user_mapper.dart';

@LazySingleton(as: UserRepo)
class UserRepoImpl implements UserRepo {
  final UserMapper _userMapper;
  final ApiAuthRemoteDataSource _apiAuthRemoteDataSource;

  UserRepoImpl({
    required this._userMapper,
    required this._apiAuthRemoteDataSource,
  });

  @override
  Future<Result<UserEntity>> login(UserEntity userEntity) async {
    try {
      final response = await _apiAuthRemoteDataSource.login(
        email: userEntity.email ?? '',
        password: userEntity.password ?? '',
      );
      final user = _userMapper.toEntity(response.data);
      return Success(data: user);
    } catch (e) {
      return Failure(messageError: e.toString());
    }
  }
}
