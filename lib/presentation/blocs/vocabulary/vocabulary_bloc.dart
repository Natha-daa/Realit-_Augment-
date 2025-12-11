// lib/presentation/blocs/vocabulary/vocabulary_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hakkilo/data/models/lesson_model.dart';
import 'package:hakkilo/data/repositories/vocabulary_repository_impl.dart';

part 'vocabulary_event.dart';
part 'vocabulary_state.dart';

class VocabularyBloc extends Bloc<VocabularyEvent, VocabularyState> {
  final VocabularyRepository _repository;

  VocabularyBloc({required VocabularyRepository repository})
      : _repository = repository,
        super(VocabularyInitial()) {
    on<LoadVocabularyEvent>(_onLoadVocabulary);
    on<SearchVocabularyEvent>(_onSearchVocabulary);
    on<FilterVocabularyByCategoryEvent>(_onFilterByCategory);
    on<AddToVocabularyEvent>(_onAddToVocabulary);
    on<RemoveFromVocabularyEvent>(_onRemoveFromVocabulary);
    on<ClearVocabularyEvent>(_onClearVocabulary);
  }

  Future<void> _onLoadVocabulary(
    LoadVocabularyEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    emit(VocabularyLoading());
    try {
      final vocabulary = await _repository.getAllVocabulary();
      final learnedCount = await _repository.getLearnedCount();
      final totalCount = await _repository.getTotalCount();
      final categories = await _repository.getCategories();

      emit(VocabularyLoaded(
        vocabulary: vocabulary,
        learnedCount: learnedCount,
        totalCount: totalCount,
        categories: categories,
      ));
    } catch (e) {
      emit(VocabularyError(message: e.toString()));
    }
  }

  Future<void> _onSearchVocabulary(
    SearchVocabularyEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    emit(VocabularyLoading());
    try {
      final vocabulary = await _repository.searchVocabulary(event.query);
      emit(VocabularyLoaded(
        vocabulary: vocabulary,
        learnedCount: 0, // Pas besoin pour la recherche
        totalCount: vocabulary.length,
        categories: const [],
      ));
    } catch (e) {
      emit(VocabularyError(message: e.toString()));
    }
  }

  Future<void> _onFilterByCategory(
    FilterVocabularyByCategoryEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    emit(VocabularyLoading());
    try {
      final vocabulary = await _repository.filterByCategory(event.category);
      emit(VocabularyLoaded(
        vocabulary: vocabulary,
        learnedCount: vocabulary.where((v) => v.isLearned).length,
        totalCount: vocabulary.length,
        categories: const [],
      ));
    } catch (e) {
      emit(VocabularyError(message: e.toString()));
    }
  }

  Future<void> _onAddToVocabulary(
    AddToVocabularyEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    try {
      await _repository.addToVocabulary(event.item);
      add(const LoadVocabularyEvent());
    } catch (e) {
      emit(VocabularyError(message: e.toString()));
    }
  }

  Future<void> _onRemoveFromVocabulary(
    RemoveFromVocabularyEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    try {
      await _repository.removeFromVocabulary(event.id);
      add(const LoadVocabularyEvent());
    } catch (e) {
      emit(VocabularyError(message: e.toString()));
    }
  }

  Future<void> _onClearVocabulary(
    ClearVocabularyEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    emit(VocabularyLoading());
    try {
      await _repository.clearVocabulary();
      add(const LoadVocabularyEvent());
    } catch (e) {
      emit(VocabularyError(message: e.toString()));
    }
  }
}
