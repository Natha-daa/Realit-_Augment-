part of 'lesson_bloc.dart';

abstract class LessonState extends Equatable {
  const LessonState();

  @override
  List<Object> get props => [];
}

class LessonInitial extends LessonState {}

class LessonLoading extends LessonState {}

class LessonDetailLoading extends LessonState {}

class LessonDownloading extends LessonState {}

class LessonDownloaded extends LessonState {}

class LessonLoaded extends LessonState {
  final List<Lesson> lessons;

  const LessonLoaded({required this.lessons});

  @override
  List<Object> get props => [lessons];
}

class LessonDetailLoaded extends LessonState {
  final List<VocabularyItem> vocabulary;

  const LessonDetailLoaded({required this.vocabulary});

  @override
  List<Object> get props => [vocabulary];
}

class VocabularyByCategoryLoaded extends LessonState {
  final List<VocabularyItem> vocabulary;

  const VocabularyByCategoryLoaded({required this.vocabulary});

  @override
  List<Object> get props => [vocabulary];
}

class LessonError extends LessonState {
  final String message;

  const LessonError({required this.message});

  @override
  List<Object> get props => [message];
}

class LessonDetailError extends LessonState {
  final String message;

  const LessonDetailError({required this.message});

  @override
  List<Object> get props => [message];
}
