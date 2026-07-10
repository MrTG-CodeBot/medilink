// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthSessionImpl _$$AuthSessionImplFromJson(Map<String, dynamic> json) =>
    _$AuthSessionImpl(
      doctor: Doctor.fromJson(json['doctor'] as Map<String, dynamic>),
      token: json['token'] as String,
      rememberMe: json['rememberMe'] as bool,
      loginTime: DateTime.parse(json['loginTime'] as String),
    );

Map<String, dynamic> _$$AuthSessionImplToJson(_$AuthSessionImpl instance) =>
    <String, dynamic>{
      'doctor': instance.doctor.toJson(),
      'token': instance.token,
      'rememberMe': instance.rememberMe,
      'loginTime': instance.loginTime.toIso8601String(),
    };
