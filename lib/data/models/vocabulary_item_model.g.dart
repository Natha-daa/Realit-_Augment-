// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocabulary_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VocabularyItemImpl _$$VocabularyItemImplFromJson(Map<String, dynamic> json) =>
    _$VocabularyItemImpl(
      id: json['id'] as String,
      fulfulde: json['fulfulde'] as String,
      french: json['french'] as String,
      phonetic: json['phonetic'] as String,
      example: json['example'] as String,
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String,
      audioUrl: json['audioUrl'] as String,
      isLearned: json['isLearned'] as bool,
      lastReviewed: json['lastReviewed'] == null
          ? null
          : DateTime.parse(json['lastReviewed'] as String),
      reviewCount: json['reviewCount'] as int,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$VocabularyItemImplToJson(
        _$VocabularyItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fulfulde': instance.fulfulde,
      'french': instance.french,
      'phonetic': instance.phonetic,
      'example': instance.example,
      'category': instance.category,
      'imageUrl': instance.imageUrl,
      'audioUrl': instance.audioUrl,
      'isLearned': instance.isLearned,
      'lastReviewed': instance.lastReviewed?.toIso8601String(),
      'reviewCount': instance.reviewCount,
      'tags': instance.tags,
    };
