import 'package:flutter_application_1/core/constant/api_endpoints.dart';
import 'package:flutter_application_1/core/network/dio_client.dart';
import 'package:injectable/injectable.dart';
import '../../model/auth_response_model.dart';
import 'api_auth_remote_data_source.dart';

@LazySingleton(as: ApiAuthRemoteDataSource)
class ApiAuthRemoteDataSourceImpl implements ApiAuthRemoteDataSource {
  final DioClient _dioClient;

  ApiAuthRemoteDataSourceImpl(this._dioClient);

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _dioClient.post(
      endpoint: ApiEndpoints.loginEndpoint,
      data: {
        'email': email,
        'password': password,
      },
    );

    return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
  }
}
