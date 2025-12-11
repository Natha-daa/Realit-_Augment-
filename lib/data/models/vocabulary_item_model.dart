// lib/data/models/vocabulary_item_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vocabulary_item_model.freezed.dart';
part 'vocabulary_item_model.g.dart';

@freezed
class VocabularyItem with _$VocabularyItem {
  const factory VocabularyItem({
    required String id,
    required String fulfulde,
    required String french,
    required String phonetic,
    required String example,
    required String category,
    required String imageUrl,
    required String audioUrl,
    required bool isLearned,
    required DateTime? lastReviewed,
    required int reviewCount,
    required List<String> tags,
  }) = _VocabularyItem;

  factory VocabularyItem.fromJson(Map<String, dynamic> json) =>
      _$VocabularyItemFromJson(json);
}
