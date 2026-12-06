import 'package:flutter_application_1/core/result/result.dart';

import '../entity/user_entity.dart';

abstract class UserRepo {

  Future<Result<UserEntity>> login(UserEntity userEntity);

}