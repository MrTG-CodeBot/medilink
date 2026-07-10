import '../../../core/config/dependency_injection.dart';
import '../../../core/services/hive_service.dart';
import '../models/appointment.dart';

class AppointmentRepository {
  final HiveService _hiveService = getIt<HiveService>();

  List<Appointment> getAppointments() {
    final list = _hiveService.getAppointments();
    if (list.isEmpty) {
      // Setup initial mock appointments
      final initialMock = [
        const Appointment(
          id: 'apt_1',
          patientName: 'Emma Wilson',
          patientId: 'PT10231',
          age: 29,
          gender: 'Female',
          phone: '+91 98765 43210',
          time: '11:30 AM',
          date: 'Today',
          status: AppointmentStatus.confirmed,
        ),
        const Appointment(
          id: 'apt_2',
          patientName: 'Liam Davis',
          patientId: 'PT10232',
          age: 34,
          gender: 'Male',
          phone: '+91 91234 56789',
          time: '02:00 PM',
          date: 'Today',
          status: AppointmentStatus.unconfirmed,
        ),
        const Appointment(
          id: 'apt_3',
          patientName: 'Sophia Miller',
          patientId: 'PT10233',
          age: 42,
          gender: 'Female',
          phone: '+91 88776 65544',
          time: '09:30 AM',
          date: 'Today',
          status: AppointmentStatus.cancelled,
        ),
        const Appointment(
          id: 'apt_4',
          patientName: 'Oliver Smith',
          patientId: 'PT10234',
          age: 50,
          gender: 'Male',
          phone: '+91 77665 54433',
          time: '04:15 PM',
          date: 'Today',
          status: AppointmentStatus.confirmed,
        ),
      ];

      // Persist to hive box
      saveAppointments(initialMock);
      return initialMock;
    }

    try {
      return list.map((e) => Appointment.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveAppointments(List<Appointment> appointments) async {
    final listMap = appointments.map((e) => e.toJson()).toList();
    await _hiveService.saveAppointments(listMap);
  }
}
