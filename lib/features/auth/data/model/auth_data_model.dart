import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'auth_data_model.g.dart';

@JsonSerializable()
class AuthDataModel {
  final UserModel? user;
  final String? token;
  @JsonKey(name: 'token_type')
  final String? tokenType;

  const AuthDataModel({
    this.user,
    this.token,
    this.tokenType,
  });

  factory AuthDataModel.fromJson(Map<String, dynamic> json) =>
      _$AuthDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuthDataModelToJson(this);
}
