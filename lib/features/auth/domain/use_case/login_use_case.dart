import 'package:flutter_application_1/core/result/result.dart';
import 'package:flutter_application_1/core/use_case/use_case.dart';
import 'package:flutter_application_1/features/auth/domain/entity/user_entity.dart';
import 'package:flutter_application_1/features/auth/domain/repo/user_repo.dart';
import 'package:injectable/injectable.dart';

class LoginParams {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});
}

@injectable
class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  final UserRepo _userRepo;

  LoginUseCase(this._userRepo);

  @override
  Future<Result<UserEntity>> call(LoginParams params) {
    return _userRepo.login(
      UserEntity(email: params.email, password: params.password),
    );
  }
}
