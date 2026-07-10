// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_note.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SessionNoteImpl _$$SessionNoteImplFromJson(Map<String, dynamic> json) =>
    _$SessionNoteImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      createdTime: DateTime.parse(json['createdTime'] as String),
    );

Map<String, dynamic> _$$SessionNoteImplToJson(_$SessionNoteImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'createdTime': instance.createdTime.toIso8601String(),
    };
