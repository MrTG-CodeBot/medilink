import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment.freezed.dart';
part 'appointment.g.dart';

enum AppointmentStatus {
  @JsonValue('confirmed')
  confirmed,
  @JsonValue('unconfirmed')
  unconfirmed,
  @JsonValue('cancelled')
  cancelled,
}

@freezed
class Appointment with _$Appointment {
  const factory Appointment({
    required String id,
    required String patientName,
    required String patientId,
    required int age,
    required String gender,
    required String phone,
    required String time,
    required String date,
    required AppointmentStatus status,
  }) = _Appointment;

  factory Appointment.fromJson(Map<String, dynamic> json) => _$AppointmentFromJson(json);
}
