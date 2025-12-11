// lib/data/repositories/vocabulary_repository_impl.dart
import 'package:hakkilo/data/models/vocabulary_item_model.dart';
import 'package:hakkilo/data/repositories/lesson_repository_impl.dart';

abstract class VocabularyRepository {
  Future<List<VocabularyItem>> getAllVocabulary();
  Future<List<VocabularyItem>> searchVocabulary(String query);
  Future<List<VocabularyItem>> filterByCategory(String category);
  Future<List<String>> getCategories();
  Future<int> getLearnedCount();
  Future<int> getTotalCount();
  Future<void> addToVocabulary(VocabularyItem item);
  Future<void> removeFromVocabulary(String id);
  Future<void> clearVocabulary();
}

class VocabularyRepositoryImpl implements VocabularyRepository {
  final LessonRepositoryImpl _lessonRepository;

  VocabularyRepositoryImpl({required LessonRepositoryImpl lessonRepository})
      : _lessonRepository = lessonRepository;

  @override
  Future<List<VocabularyItem>> getAllVocabulary() async {
    final allVocabulary = <VocabularyItem>[];
    final categories = await getCategories();

    for (final category in categories) {
      final items = await _lessonRepository.getVocabularyByCategory(category);
      allVocabulary.addAll(items);
    }

    return allVocabulary;
  }

  @override
  Future<List<VocabularyItem>> searchVocabulary(String query) async {
    final allItems = await getAllVocabulary();
    final queryLower = query.toLowerCase();

    return allItems.where((item) {
      return item.fulfulde.toLowerCase().contains(queryLower) ||
          item.french.toLowerCase().contains(queryLower) ||
          item.tags.any((tag) => tag.toLowerCase().contains(queryLower));
    }).toList();
  }

  @override
  Future<List<VocabularyItem>> filterByCategory(String category) async {
    return await _lessonRepository.getVocabularyByCategory(category);
  }

  @override
  Future<List<String>> getCategories() async {
    return ['nature', 'animals', 'house', 'food', 'clothes', 'conversations'];
  }

  @override
  Future<int> getLearnedCount() async {
    final learned = await _lessonRepository.getLearnedVocabulary();
    return learned.length;
  }

  @override
  Future<int> getTotalCount() async {
    final allItems = await getAllVocabulary();
    return allItems.length;
  }

  @override
  Future<void> addToVocabulary(VocabularyItem item) async {
    // Dans une vraie implémentation, on sauvegarderait dans Firestore
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> removeFromVocabulary(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> clearVocabulary() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
