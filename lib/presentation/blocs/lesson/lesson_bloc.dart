// lib/presentation/blocs/lesson/lesson_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hakkilo/data/models/lesson_model.dart';
import 'package:hakkilo/data/models/vocabulary_item_model.dart';
import 'package:hakkilo/data/repositories/lesson_repository_impl.dart';

part 'lesson_event.dart';
part 'lesson_state.dart';

class LessonBloc extends Bloc<LessonEvent, LessonState> {
  final LessonRepository _repository;

  LessonBloc({required LessonRepository repository})
      : _repository = repository,
        super(LessonInitial()) {
    on<LoadLessonsEvent>(_onLoadLessons);
    on<LoadLessonDetailEvent>(_onLoadLessonDetail);
    on<LoadVocabularyByCategoryEvent>(_onLoadVocabularyByCategory);
    on<MarkWordAsLearnedEvent>(_onMarkWordAsLearned);
    on<DownloadLessonEvent>(_onDownloadLesson);
  }

  Future<void> _onLoadLessons(
    LoadLessonsEvent event,
    Emitter<LessonState> emit,
  ) async {
    emit(LessonLoading());
    try {
      final lessons = await _repository.getLessons();
      emit(LessonLoaded(lessons: lessons));
    } catch (e) {
      emit(LessonError(message: e.toString()));
    }
  }

  Future<void> _onLoadLessonDetail(
    LoadLessonDetailEvent event,
    Emitter<LessonState> emit,
  ) async {
    emit(LessonDetailLoading());
    try {
      final vocabulary = await _repository.getVocabularyByCategory(
        event.category,
      );
      emit(LessonDetailLoaded(vocabulary: vocabulary));
    } catch (e) {
      emit(LessonDetailError(message: e.toString()));
    }
  }

  Future<void> _onLoadVocabularyByCategory(
    LoadVocabularyByCategoryEvent event,
    Emitter<LessonState> emit,
  ) async {
    try {
      final vocabulary = await _repository.getVocabularyByCategory(
        event.category,
      );
      emit(VocabularyByCategoryLoaded(vocabulary: vocabulary));
    } catch (e) {
      emit(LessonError(message: e.toString()));
    }
  }

  Future<void> _onMarkWordAsLearned(
    MarkWordAsLearnedEvent event,
    Emitter<LessonState> emit,
  ) async {
    try {
      await _repository.markVocabularyAsLearned(event.wordId);

      // Recharger les données
      if (state is LessonDetailLoaded) {
        final currentState = state as LessonDetailLoaded;
        final updatedVocabulary = currentState.vocabulary.map((item) {
          if (item.id == event.wordId) {
            return item.copyWith(
              isLearned: true,
              lastReviewed: DateTime.now(),
              reviewCount: item.reviewCount + 1,
            );
          }
          return item;
        }).toList();

        emit(LessonDetailLoaded(vocabulary: updatedVocabulary));
      }
    } catch (e) {
      emit(LessonError(message: e.toString()));
    }
  }

  Future<void> _onDownloadLesson(
    DownloadLessonEvent event,
    Emitter<LessonState> emit,
  ) async {
    emit(LessonDownloading());
    try {
      await _repository.downloadLessonForOffline(event.category);
      emit(LessonDownloaded());

      // Recharger les leçons
      final lessons = await _repository.getLessons();
      emit(LessonLoaded(lessons: lessons));
    } catch (e) {
      emit(LessonError(message: e.toString()));
    }
  }
}
