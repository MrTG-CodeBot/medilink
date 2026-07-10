// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppointmentImpl _$$AppointmentImplFromJson(Map<String, dynamic> json) =>
    _$AppointmentImpl(
      id: json['id'] as String,
      patientName: json['patientName'] as String,
      patientId: json['patientId'] as String,
      age: (json['age'] as num).toInt(),
      gender: json['gender'] as String,
      phone: json['phone'] as String,
      time: json['time'] as String,
      date: json['date'] as String,
      status: $enumDecode(_$AppointmentStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$$AppointmentImplToJson(_$AppointmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patientName': instance.patientName,
      'patientId': instance.patientId,
      'age': instance.age,
      'gender': instance.gender,
      'phone': instance.phone,
      'time': instance.time,
      'date': instance.date,
      'status': _$AppointmentStatusEnumMap[instance.status]!,
    };

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.confirmed: 'confirmed',
  AppointmentStatus.unconfirmed: 'unconfirmed',
  AppointmentStatus.cancelled: 'cancelled',
};
