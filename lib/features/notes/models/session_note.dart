import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_note.freezed.dart';
part 'session_note.g.dart';

@freezed
class SessionNote with _$SessionNote {
  const factory SessionNote({
    required String id,
    required String title,
    required String description,
    required DateTime createdTime,
  }) = _SessionNote;

  factory SessionNote.fromJson(Map<String, dynamic> json) => _$SessionNoteFromJson(json);
}
