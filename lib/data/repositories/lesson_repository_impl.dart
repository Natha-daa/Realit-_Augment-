// lib/data/repositories/lesson_repository_impl.dart
import 'dart:async';
import 'package:hakkilo/data/models/lesson_model.dart';
import 'package:hakkilo/data/models/vocabulary_item_model.dart';

abstract class LessonRepository {
  Future<List<Lesson>> getLessons();
  Future<List<VocabularyItem>> getVocabularyByCategory(String category);
  Future<VocabularyItem> getVocabularyItem(String id);
  Future<void> markVocabularyAsLearned(String id);
  Future<void> updateVocabularyProgress(String id, bool learned);
  Future<double> getOverallProgress();
  Future<void> downloadLessonForOffline(String category);
  Future<List<VocabularyItem>> getLearnedVocabulary();
}

class LessonRepositoryImpl implements LessonRepository {
  // Mock data migrée depuis React
  final Map<String, List<VocabularyItem>> _vocabularyData = {
    'nature': [
      VocabularyItem(
        id: '1',
        fulfulde: 'Lekki',
        french: 'Arbre',
        phonetic: 'Lek-ki',
        example: 'Lekki ɗii ko bonɗo - Cet arbre est grand',
        category: 'Nature',
        imageUrl: 'https://source.unsplash.com/400x300/?tree,nature',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 3,
        tags: ['nature', 'plante', 'environnement'],
      ),
      VocabularyItem(
        id: '2',
        fulfulde: 'Ndiyam',
        french: 'Eau',
        phonetic: 'Ndi-yam',
        example: 'Ndiyam ko heɓi - L\'eau est froide',
        category: 'Nature',
        imageUrl: 'https://source.unsplash.com/400x300/?water,drop',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 2,
        tags: ['nature', 'liquide', 'ressource'],
      ),
      VocabularyItem(
        id: '3',
        fulfulde: 'Naange',
        french: 'Soleil',
        phonetic: 'Naan-ge',
        example: 'Naange ɗoo yiɗi - Le soleil brille',
        category: 'Nature',
        imageUrl: 'https://source.unsplash.com/400x300/?sun,sky',
        audioUrl: '',
        isLearned: false,
        lastReviewed: null,
        reviewCount: 0,
        tags: ['nature', 'ciel', 'lumière'],
      ),
    ],
    'animals': [
      VocabularyItem(
        id: '4',
        fulfulde: 'Nage',
        french: 'Vache',
        phonetic: 'Na-ge',
        example: 'Nage ndii kosi - La vache donne du lait',
        category: 'Animaux',
        imageUrl: 'https://source.unsplash.com/400x300/?cow,farm',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 4,
        tags: ['animaux', 'ferme', 'mammifère'],
      ),
      VocabularyItem(
        id: '5',
        fulfulde: 'Baleejo',
        french: 'Chien',
        phonetic: 'Ba-lee-jo',
        example: 'Baleejo am ko moƴƴi - Mon chien est gentil',
        category: 'Animaux',
        imageUrl: 'https://source.unsplash.com/400x300/?dog,pet',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 3,
        tags: ['animaux', 'domestique', 'compagnie'],
      ),
      VocabularyItem(
        id: '6',
        fulfulde: 'Gerte',
        french: 'Oiseau',
        phonetic: 'Ger-te',
        example: 'Gerte ɗee wiyi - L\'oiseau chante',
        category: 'Animaux',
        imageUrl: 'https://source.unsplash.com/400x300/?bird,flying',
        audioUrl: '',
        isLearned: false,
        lastReviewed: null,
        reviewCount: 0,
        tags: ['animaux', 'vol', 'plumage'],
      ),
    ],
    'house': [
      VocabularyItem(
        id: '7',
        fulfulde: 'Suudu',
        french: 'Maison',
        phonetic: 'Suu-du',
        example: 'Suudu mum ko ɓuri - Sa maison est belle',
        category: 'Maison',
        imageUrl: 'https://source.unsplash.com/400x300/?house,home',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 5,
        tags: ['maison', 'habitation', 'bâtiment'],
      ),
      VocabularyItem(
        id: '8',
        fulfulde: 'Gure',
        french: 'Porte',
        phonetic: 'Gu-re',
        example: 'Uddit gure ndee - Ouvre cette porte',
        category: 'Maison',
        imageUrl: 'https://source.unsplash.com/400x300/?door,entrance',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 2,
        tags: ['maison', 'entrée', 'ouverture'],
      ),
      VocabularyItem(
        id: '9',
        fulfulde: 'Loowgal',
        french: 'Fenêtre',
        phonetic: 'Loow-gal',
        example: 'Loowgal ngal ko poti - La fenêtre est cassée',
        category: 'Maison',
        imageUrl: 'https://source.unsplash.com/400x300/?window,glass',
        audioUrl: '',
        isLearned: false,
        lastReviewed: null,
        reviewCount: 0,
        tags: ['maison', 'lumière', 'vue'],
      ),
    ],
    'food': [
      VocabularyItem(
        id: '10',
        fulfulde: 'Mburu',
        french: 'Pain',
        phonetic: 'Mbu-ru',
        example: 'Mburu ɗee ko heewi - Le pain est chaud',
        category: 'Nourriture',
        imageUrl: 'https://source.unsplash.com/400x300/?bread,food',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 3,
        tags: ['nourriture', 'boulangerie', 'base'],
      ),
      VocabularyItem(
        id: '11',
        fulfulde: 'Kosam',
        french: 'Lait',
        phonetic: 'Ko-sam',
        example: 'Yaroy kosam - Bois du lait',
        category: 'Nourriture',
        imageUrl: 'https://source.unsplash.com/400x300/?milk,glass',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 2,
        tags: ['nourriture', 'boisson', 'laitier'],
      ),
      VocabularyItem(
        id: '12',
        fulfulde: 'Nebbam',
        french: 'Viande',
        phonetic: 'Neb-bam',
        example: 'Nebbam ngam njaamaandi - Viande pour manger',
        category: 'Nourriture',
        imageUrl: 'https://source.unsplash.com/400x300/?meat,food',
        audioUrl: '',
        isLearned: false,
        lastReviewed: null,
        reviewCount: 0,
        tags: ['nourriture', 'protéine', 'animal'],
      ),
    ],
    'clothes': [
      VocabularyItem(
        id: '13',
        fulfulde: 'Kilgal',
        french: 'Vêtement',
        phonetic: 'Kil-gal',
        example: 'Kilgal mum ko ɓuri - Son vêtement est beau',
        category: 'Vêtements',
        imageUrl: 'https://source.unsplash.com/400x300/?clothing,fashion',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 4,
        tags: ['vêtements', 'habillement', 'textile'],
      ),
      VocabularyItem(
        id: '14',
        fulfulde: 'Naawoore',
        french: 'Chaussure',
        phonetic: 'Naa-woo-re',
        example: 'Naawoore ɗee ko hesɗi - La chaussure est neuve',
        category: 'Vêtements',
        imageUrl: 'https://source.unsplash.com/400x300/?shoes,sneakers',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 2,
        tags: ['vêtements', 'chaussure', 'pied'],
      ),
      VocabularyItem(
        id: '15',
        fulfulde: 'Koorka',
        french: 'Chapeau',
        phonetic: 'Koor-ka',
        example: 'Koorka am ko ɓuri - Mon chapeau est beau',
        category: 'Vêtements',
        imageUrl: 'https://source.unsplash.com/400x300/?hat,accessory',
        audioUrl: '',
        isLearned: false,
        lastReviewed: null,
        reviewCount: 0,
        tags: ['vêtements', 'accessoire', 'tête'],
      ),
    ],
    'conversations': [
      VocabularyItem(
        id: '16',
        fulfulde: 'Jaaraama',
        french: 'Bonjour',
        phonetic: 'Jaa-raa-ma',
        example: 'Jaaraama, no mbaddaa? - Bonjour, comment vas-tu?',
        category: 'Conversations',
        imageUrl: 'https://source.unsplash.com/400x300/?greeting,people',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 6,
        tags: ['conversation', 'salutation', 'politesse'],
      ),
      VocabularyItem(
        id: '17',
        fulfulde: 'A jaraama',
        french: 'Merci',
        phonetic: 'A ja-raa-ma',
        example: 'A jaraama e maɓɓe - Merci beaucoup',
        category: 'Conversations',
        imageUrl: 'https://source.unsplash.com/400x300/?thank,you,hands',
        audioUrl: '',
        isLearned: true,
        lastReviewed: DateTime.now(),
        reviewCount: 5,
        tags: ['conversation', 'remerciement', 'politesse'],
      ),
      VocabularyItem(
        id: '18',
        fulfulde: 'On waawi',
        french: 'Au revoir',
        phonetic: 'On waa-wi',
        example: 'On waawi, haa jooni - Au revoir, à bientôt',
        category: 'Conversations',
        imageUrl: 'https://source.unsplash.com/400x300/?goodbye,waving',
        audioUrl: '',
        isLearned: false,
        lastReviewed: null,
        reviewCount: 0,
        tags: ['conversation', 'adieu', 'politesse'],
      ),
    ],
  };

  final List<Lesson> _lessons = [
    Lesson(
      id: 'nature',
      title: 'Nature',
      category: 'nature',
      color: '#4CAF50',
      wordCount: 24,
      progress: 0.75,
      isCompleted: false,
      isAvailableOffline: true,
      lastAccessed: DateTime.now(),
    ),
    Lesson(
      id: 'animals',
      title: 'Animaux',
      category: 'animals',
      color: '#FF9800',
      wordCount: 32,
      progress: 0.66,
      isCompleted: false,
      isAvailableOffline: false,
      lastAccessed: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Lesson(
      id: 'house',
      title: 'Maison',
      category: 'house',
      color: '#1E88E5',
      wordCount: 28,
      progress: 0.33,
      isCompleted: false,
      isAvailableOffline: true,
      lastAccessed: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Lesson(
      id: 'food',
      title: 'Nourriture',
      category: 'food',
      color: '#E91E63',
      wordCount: 45,
      progress: 0.50,
      isCompleted: false,
      isAvailableOffline: false,
      lastAccessed: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Lesson(
      id: 'clothes',
      title: 'Vêtements',
      category: 'clothes',
      color: '#9C27B0',
      wordCount: 21,
      progress: 0.25,
      isCompleted: false,
      isAvailableOffline: false,
      lastAccessed: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Lesson(
      id: 'conversations',
      title: 'Conversations',
      category: 'conversations',
      color: '#FFC107',
      wordCount: 18,
      progress: 0.90,
      isCompleted: true,
      isAvailableOffline: true,
      lastAccessed: DateTime.now(),
    ),
  ];

  @override
  Future<List<Lesson>> getLessons() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _lessons;
  }

  @override
  Future<List<VocabularyItem>> getVocabularyByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _vocabularyData[category] ?? [];
  }

  @override
  Future<VocabularyItem> getVocabularyItem(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    for (final items in _vocabularyData.values) {
      final item = items.firstWhere((item) => item.id == id);
      if (item.id == id) return item;
    }
    throw Exception('Vocabulary item not found: $id');
  }

  @override
  Future<void> markVocabularyAsLearned(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    for (final items in _vocabularyData.values) {
      final index = items.indexWhere((item) => item.id == id);
      if (index != -1) {
        final item = items[index];
        _vocabularyData[item.category]![index] = item.copyWith(
          isLearned: true,
          lastReviewed: DateTime.now(),
          reviewCount: item.reviewCount + 1,
        );
        break;
      }
    }
  }

  @override
  Future<void> updateVocabularyProgress(String id, bool learned) async {
    await markVocabularyAsLearned(id);
  }

  @override
  Future<double> getOverallProgress() async {
    final allItems = _vocabularyData.values.expand((items) => items).toList();
    final learnedCount = allItems.where((item) => item.isLearned).length;
    return allItems.isEmpty ? 0.0 : learnedCount / allItems.length;
  }

  @override
  Future<void> downloadLessonForOffline(String category) async {
    await Future.delayed(const Duration(seconds: 2));
    // Simuler le téléchargement
    final index = _lessons.indexWhere((lesson) => lesson.category == category);
    if (index != -1) {
      _lessons[index] = _lessons[index].copyWith(
        isAvailableOffline: true,
      );
    }
  }

  @override
  Future<List<VocabularyItem>> getLearnedVocabulary() async {
    final allItems = _vocabularyData.values.expand((items) => items).toList();
    return allItems.where((item) => item.isLearned).toList();
  }
}
