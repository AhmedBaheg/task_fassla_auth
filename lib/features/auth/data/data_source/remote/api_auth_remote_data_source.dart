import '../../model/auth_response_model.dart';

abstract class ApiAuthRemoteDataSource {
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  });
}
