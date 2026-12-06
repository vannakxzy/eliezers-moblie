import 'package:freezed_annotation/freezed_annotation.dart';

part 'bible_image_entity.freezed.dart';
part 'bible_image_entity.g.dart';

@freezed
class BibleImageEntity with _$BibleImageEntity {
  const factory BibleImageEntity(
      {@Default('') String id,
      @Default('') String image_url,
      @Default('') String passage_id,
      @Default('') String attribution,
      @Default('') String language_tag,
      @Default(0) int width,
      @Default(0) int height,
      @Default(0) int aspect_ratio}) = _BibleImageEntity;
  factory BibleImageEntity.fromJson(Map<String, dynamic> json) =>
      _$BibleImageEntityFromJson(json);
}
