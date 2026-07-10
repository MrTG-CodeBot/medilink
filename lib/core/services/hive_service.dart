import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

class HiveService {
  late Box _authBox;
  late Box _notesBox;
  late Box _settingsBox;
  late Box _appointmentBox;

  Future<void> init() async {
    await Hive.initFlutter();
    
    // Open the boxes
    _authBox = await Hive.openBox(AppConstants.authBox);
    _notesBox = await Hive.openBox(AppConstants.notesBox);
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
    _appointmentBox = await Hive.openBox(AppConstants.appointmentBox);
  }

  // --- Auth Box Helpers ---
  Map<String, dynamic>? getAuthSession() {
    final data = _authBox.get(AppConstants.keyAuthSession);
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  Future<void> saveAuthSession(Map<String, dynamic> sessionJson) async {
    await _authBox.put(AppConstants.keyAuthSession, sessionJson);
  }

  Future<void> deleteAuthSession() async {
    await _authBox.delete(AppConstants.keyAuthSession);
  }

  bool getRememberMe() {
    return _authBox.get(AppConstants.keyRememberMe, defaultValue: false);
  }

  Future<void> saveRememberMe(bool value) async {
    await _authBox.put(AppConstants.keyRememberMe, value);
  }

  String getSavedEmail() {
    return _authBox.get(AppConstants.keySavedEmail, defaultValue: '');
  }

  Future<void> saveSavedEmail(String email) async {
    await _authBox.put(AppConstants.keySavedEmail, email);
  }

  // --- Notes Box Helpers ---
  List<Map<String, dynamic>> getNotes() {
    final list = _notesBox.get(AppConstants.keyNotesList);
    if (list == null) return [];
    return (list as List).map((e) => Map<String, dynamic>.from(e)).toList();
  }

  Future<void> saveNotes(List<Map<String, dynamic>> notesJson) async {
    await _notesBox.put(AppConstants.keyNotesList, notesJson);
  }

  // --- Settings Box Helpers ---
  bool getDarkMode() {
    return _settingsBox.get(AppConstants.keyDarkMode, defaultValue: false);
  }

  Future<void> saveDarkMode(bool isEnabled) async {
    await _settingsBox.put(AppConstants.keyDarkMode, isEnabled);
  }

  // --- Appointment Box Helpers ---
  List<Map<String, dynamic>> getAppointments() {
    final list = _appointmentBox.get(AppConstants.keyAppointmentsList);
    if (list == null) return [];
    return (list as List).map((e) => Map<String, dynamic>.from(e)).toList();
  }

  Future<void> saveAppointments(List<Map<String, dynamic>> appointmentsJson) async {
    await _appointmentBox.put(AppConstants.keyAppointmentsList, appointmentsJson);
  }

  // --- General Box Cleanups ---
  Future<void> clearAll() async {
    await _authBox.clear();
    await _notesBox.clear();
    await _settingsBox.clear();
    await _appointmentBox.clear();
  }
}
