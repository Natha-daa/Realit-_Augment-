part of 'lesson_bloc.dart';

abstract class LessonEvent extends Equatable {
  const LessonEvent();

  @override
  List<Object> get props => [];
}

class LoadLessonsEvent extends LessonEvent {
  const LoadLessonsEvent();
}

class LoadLessonDetailEvent extends LessonEvent {
  final String category;

  const LoadLessonDetailEvent(this.category);

  @override
  List<Object> get props => [category];
}

class LoadVocabularyByCategoryEvent extends LessonEvent {
  final String category;

  const LoadVocabularyByCategoryEvent(this.category);

  @override
  List<Object> get props => [category];
}

class MarkWordAsLearnedEvent extends LessonEvent {
  final String wordId;

  const MarkWordAsLearnedEvent(this.wordId);

  @override
  List<Object> get props => [wordId];
}

class DownloadLessonEvent extends LessonEvent {
  final String category;

  const DownloadLessonEvent(this.category);

  @override
  List<Object> get props => [category];
}
