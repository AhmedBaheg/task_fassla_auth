import 'package:json_annotation/json_annotation.dart';
import 'auth_data_model.dart';

part 'auth_response_model.g.dart';

@JsonSerializable()
class AuthResponseModel {
  final bool? status;
  final int? code;
  final String? message;
  final AuthDataModel? data;

  const AuthResponseModel({
    this.status,
    this.code,
    this.message,
    this.data,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseModelToJson(this);
}
