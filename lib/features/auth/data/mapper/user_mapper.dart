import 'package:injectable/injectable.dart';

import '../../domain/entity/user_entity.dart';
import '../model/auth_data_model.dart';

@lazySingleton
class UserMapper {
  UserEntity toEntity(AuthDataModel? data) {
    return UserEntity(
      id: data?.user?.id,
      name: data?.user?.name,
      email: data?.user?.email,
      phone: data?.user?.phone,
      role: data?.user?.role,
      status: data?.user?.status,
      city: data?.user?.city,
      jobTitle: data?.user?.jobTitle,
      company: data?.user?.company,
      bio: data?.user?.bio,
      avatar: data?.user?.avatar,
      token: data?.token,
      tokenType: data?.tokenType,
    );
  }
}
