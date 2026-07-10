import '../../../core/config/dependency_injection.dart';
import '../../../core/services/hive_service.dart';
import '../models/session_note.dart';

class NotesRepository {
  final HiveService _hiveService = getIt<HiveService>();

  List<SessionNote> getNotes() {
    final list = _hiveService.getNotes();
    if (list.isEmpty) {
      // Setup some default clinical notes
      final initialNotes = [
        SessionNote(
          id: 'note_1',
          title: 'Emma Wilson - General Checkup',
          description: 'Patient reports mild fatigue and sleep disruption over the past two weeks. Advised blood profile (CBC, Thyroid, Vitamin D) and basic sleep hygiene. Schedule follow-up in two weeks.',
          createdTime: DateTime.now().subtract(const Duration(days: 2)),
        ),
        SessionNote(
          id: 'note_2',
          title: 'Liam Davis - Cardiology Consultation',
          description: 'Discussed exercise-induced palpitations. Blood pressure was slightly elevated (135/85 mmHg). EKG performed: normal sinus rhythm. Recommend 24h Holter monitoring.',
          createdTime: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];
      saveNotes(initialNotes);
      return initialNotes;
    }
    try {
      return list.map((e) => SessionNote.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveNotes(List<SessionNote> notes) async {
    final listMap = notes.map((e) => e.toJson()).toList();
    await _hiveService.saveNotes(listMap);
  }
}
