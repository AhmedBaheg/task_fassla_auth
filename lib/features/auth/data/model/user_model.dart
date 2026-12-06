import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;
  final String? role;
  final String? status;
  @JsonKey(name: 'fcm_token')
  final String? fcmToken;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final String? city;
  @JsonKey(name: 'job_title')
  final String? jobTitle;
  final String? company;
  final String? bio;
  final String? avatar;

  const UserModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.emailVerifiedAt,
    this.role,
    this.status,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
    this.city,
    this.jobTitle,
    this.company,
    this.bio,
    this.avatar,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
