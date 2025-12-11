// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LessonImpl _$$LessonImplFromJson(Map<String, dynamic> json) => _$LessonImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      color: json['color'] as String,
      wordCount: json['wordCount'] as int,
      progress: (json['progress'] as num).toDouble(),
      isCompleted: json['isCompleted'] as bool,
      isAvailableOffline: json['isAvailableOffline'] as bool,
      lastAccessed: json['lastAccessed'] == null
          ? null
          : DateTime.parse(json['lastAccessed'] as String),
    );

Map<String, dynamic> _$$LessonImplToJson(_$LessonImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': instance.category,
      'color': instance.color,
      'wordCount': instance.wordCount,
      'progress': instance.progress,
      'isCompleted': instance.isCompleted,
      'isAvailableOffline': instance.isAvailableOffline,
      'lastAccessed': instance.lastAccessed?.toIso8-601String(),
    };
