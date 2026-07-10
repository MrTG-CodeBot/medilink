// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_note.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SessionNote _$SessionNoteFromJson(Map<String, dynamic> json) {
  return _SessionNote.fromJson(json);
}

/// @nodoc
mixin _$SessionNote {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  DateTime get createdTime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SessionNoteCopyWith<SessionNote> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionNoteCopyWith<$Res> {
  factory $SessionNoteCopyWith(
          SessionNote value, $Res Function(SessionNote) then) =
      _$SessionNoteCopyWithImpl<$Res, SessionNote>;
  @useResult
  $Res call(
      {String id, String title, String description, DateTime createdTime});
}

/// @nodoc
class _$SessionNoteCopyWithImpl<$Res, $Val extends SessionNote>
    implements $SessionNoteCopyWith<$Res> {
  _$SessionNoteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? createdTime = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdTime: null == createdTime
          ? _value.createdTime
          : createdTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SessionNoteImplCopyWith<$Res>
    implements $SessionNoteCopyWith<$Res> {
  factory _$$SessionNoteImplCopyWith(
          _$SessionNoteImpl value, $Res Function(_$SessionNoteImpl) then) =
      __$$SessionNoteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String title, String description, DateTime createdTime});
}

/// @nodoc
class __$$SessionNoteImplCopyWithImpl<$Res>
    extends _$SessionNoteCopyWithImpl<$Res, _$SessionNoteImpl>
    implements _$$SessionNoteImplCopyWith<$Res> {
  __$$SessionNoteImplCopyWithImpl(
      _$SessionNoteImpl _value, $Res Function(_$SessionNoteImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? createdTime = null,
  }) {
    return _then(_$SessionNoteImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      createdTime: null == createdTime
          ? _value.createdTime
          : createdTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionNoteImpl implements _SessionNote {
  const _$SessionNoteImpl(
      {required this.id,
      required this.title,
      required this.description,
      required this.createdTime});

  factory _$SessionNoteImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionNoteImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final DateTime createdTime;

  @override
  String toString() {
    return 'SessionNote(id: $id, title: $title, description: $description, createdTime: $createdTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionNoteImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdTime, createdTime) ||
                other.createdTime == createdTime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, description, createdTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionNoteImplCopyWith<_$SessionNoteImpl> get copyWith =>
      __$$SessionNoteImplCopyWithImpl<_$SessionNoteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionNoteImplToJson(
      this,
    );
  }
}

abstract class _SessionNote implements SessionNote {
  const factory _SessionNote(
      {required final String id,
      required final String title,
      required final String description,
      required final DateTime createdTime}) = _$SessionNoteImpl;

  factory _SessionNote.fromJson(Map<String, dynamic> json) =
      _$SessionNoteImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  DateTime get createdTime;
  @override
  @JsonKey(ignore: true)
  _$$SessionNoteImplCopyWith<_$SessionNoteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
