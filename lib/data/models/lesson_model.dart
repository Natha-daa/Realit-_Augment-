// lib/data/models/lesson_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_model.freezed.dart';
part 'lesson_model.g.dart';

@freezed
class Lesson with _$Lesson {
  const factory Lesson({
    required String id,
    required String title,
    required String category,
    required String color,
    required int wordCount,
    required double progress,
    required bool isCompleted,
    required bool isAvailableOffline,
    required DateTime? lastAccessed,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);
}
