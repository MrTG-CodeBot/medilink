import 'package:flutter_test/flutter_test.dart';
import 'package:medilink/features/authentication/models/doctor.dart';
import 'package:medilink/features/notes/models/session_note.dart';

void main() {
  group('CareSync Model Tests', () {
    test('Doctor Model Instantiation and Serialization', () {
      final doctor = Doctor(
        name: 'Dr. John Carter',
        email: 'doctor@caresync.com',
        avatarUrl: 'https://avatar.url',
        specialization: 'Cardiologist',
      );

      expect(doctor.name, 'Dr. John Carter');
      expect(doctor.specialization, 'Cardiologist');

      final json = doctor.toJson();
      expect(json['name'], 'Dr. John Carter');
      expect(json['specialization'], 'Cardiologist');

      final parsed = Doctor.fromJson(json);
      expect(parsed.name, doctor.name);
    });

    test('SessionNote Model Instantiation and Serialization', () {
      final now = DateTime.now();
      final note = SessionNote(
        id: 'note_123',
        title: 'Patient Emma Wilson',
        description: 'Advised checkup.',
        createdTime: now,
      );

      expect(note.id, 'note_123');
      expect(note.title, 'Patient Emma Wilson');

      final json = note.toJson();
      expect(json['id'], 'note_123');
      
      final parsed = SessionNote.fromJson(json);
      expect(parsed.id, note.id);
    });
  });
}
