// lib/data/models/quiz_question_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_question_model.freezed.dart';
part 'quiz_question_model.g.dart';

@freezed
class QuizQuestion with _$QuizQuestion {
  const factory QuizQuestion({
    required String id,
    required String question,
    required String image,
    required List<String> options,
    required int correctAnswer,
    required String? explanation,
    required int difficulty,
  }) = _QuizQuestion;

  factory QuizQuestion.fromJson(Map<String, dynamic> json) =>
      _$QuizQuestionFromJson(json);
}
