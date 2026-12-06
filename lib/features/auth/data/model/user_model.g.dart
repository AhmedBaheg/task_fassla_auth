// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  emailVerifiedAt: json['email_verified_at'] as String?,
  role: json['role'] as String?,
  status: json['status'] as String?,
  fcmToken: json['fcm_token'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  city: json['city'] as String?,
  jobTitle: json['job_title'] as String?,
  company: json['company'] as String?,
  bio: json['bio'] as String?,
  avatar: json['avatar'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'email_verified_at': instance.emailVerifiedAt,
  'role': instance.role,
  'status': instance.status,
  'fcm_token': instance.fcmToken,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'city': instance.city,
  'job_title': instance.jobTitle,
  'company': instance.company,
  'bio': instance.bio,
  'avatar': instance.avatar,
};
