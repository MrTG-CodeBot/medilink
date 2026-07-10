import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/appointment.dart';
import '../repositories/appointment_repository.dart';

final appointmentRepositoryProvider = Provider<AppointmentRepository>((ref) {
  return AppointmentRepository();
});

class AppointmentNotifier extends StateNotifier<List<Appointment>> {
  final AppointmentRepository _repository;
  int _completedCallCount = 0; // Incremented when a user successfully ends a video call

  AppointmentNotifier(this._repository) : super([]) {
    loadAppointments();
  }

  void loadAppointments() {
    state = _repository.getAppointments();
  }

  Future<void> updateStatus(String id, AppointmentStatus status) async {
    final updatedList = state.map((apt) {
      if (apt.id == id) {
        return apt.copyWith(status: status);
      }
      return apt;
    }).toList();
    
    state = updatedList;
    await _repository.saveAppointments(updatedList);
  }

  void incrementCompletedCalls() {
    _completedCallCount++;
  }

  // Dashboard Stats Calculations
  int get totalAppointments => state.length;
  int get completedSessions => 2 + _completedCallCount; // Start with 2 completed, add any calls done in session
  int get pendingAppointments => state.where((e) => e.status == AppointmentStatus.unconfirmed).length;
  int get cancelledAppointments => state.where((e) => e.status == AppointmentStatus.cancelled).length;
}

final appointmentProvider = StateNotifierProvider<AppointmentNotifier, List<Appointment>>((ref) {
  final repo = ref.watch(appointmentRepositoryProvider);
  return AppointmentNotifier(repo);
});
