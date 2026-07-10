import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/session_note.dart';
import '../repositories/notes_repository.dart';

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return NotesRepository();
});

class NotesNotifier extends StateNotifier<List<SessionNote>> {
  final NotesRepository _repository;
  final _uuid = const Uuid();

  NotesNotifier(this._repository) : super([]) {
    loadNotes();
  }

  void loadNotes() {
    state = _repository.getNotes();
  }

  Future<void> addNote(String title, String description) async {
    final newNote = SessionNote(
      id: _uuid.v4(),
      title: title.trim(),
      description: description.trim(),
      createdTime: DateTime.now(),
    );

    final updatedList = [newNote, ...state];
    state = updatedList;
    await _repository.saveNotes(updatedList);
  }

  Future<void> editNote(String id, String title, String description) async {
    final updatedList = state.map((note) {
      if (note.id == id) {
        return note.copyWith(
          title: title.trim(),
          description: description.trim(),
          createdTime: DateTime.now(), // update date to edit time or keep original? Update is typical, but let's keep original or update it. Let's update.
        );
      }
      return note;
    }).toList();

    state = updatedList;
    await _repository.saveNotes(updatedList);
  }

  Future<void> deleteNote(String id) async {
    final updatedList = state.where((note) => note.id != id).toList();
    state = updatedList;
    await _repository.saveNotes(updatedList);
  }
}

final notesProvider = StateNotifierProvider<NotesNotifier, List<SessionNote>>((ref) {
  final repo = ref.watch(notesRepositoryProvider);
  return NotesNotifier(repo);
});

// Helper provider for filtered and sorted notes
final searchQueryProvider = StateProvider<String>((ref) => '');
final sortAscendingProvider = StateProvider<bool>((ref) => false); // default latest first

final filteredNotesProvider = Provider<List<SessionNote>>((ref) {
  final notes = ref.watch(notesProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final sortAscending = ref.watch(sortAscendingProvider);

  List<SessionNote> filtered = notes;
  
  if (query.isNotEmpty) {
    filtered = notes.where((note) {
      return note.title.toLowerCase().contains(query) ||
             note.description.toLowerCase().contains(query);
    }).toList();
  }

  filtered.sort((a, b) {
    if (sortAscending) {
      return a.createdTime.compareTo(b.createdTime);
    } else {
      return b.createdTime.compareTo(a.createdTime);
    }
  });

  return filtered;
});
