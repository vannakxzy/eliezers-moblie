import 'package:json_annotation/json_annotation.dart';

import '../../../features/bible/domain/entities/bible_image_entity.dart';

part 'bible_image_model.g.dart';

@JsonSerializable()
class BibleImageModel {
  BibleImageModel({
    this.id,
    this.image_url,
    this.passage_id,
    this.attribution,
    this.language_tag,
    this.width,
    this.height,
    this.aspect_ratio,
  });

  String? id;
  String? image_url;
  String? passage_id;
  String? attribution;
  String? language_tag;
  int? width;
  int? height;
  int? aspect_ratio;

  factory BibleImageModel.fromJson(Map<String, dynamic> json) =>
      _$BibleImageModelFromJson(json);

  Map<String, dynamic> toJson() => _$BibleImageModelToJson(this);
}

extension BibleImageModelToEntity on BibleImageModel {
  BibleImageEntity toEntity() => BibleImageEntity(
        id: id ?? '',
        image_url: image_url ?? '',
        passage_id: passage_id ?? '',
        attribution: attribution ?? '',
        language_tag: language_tag ?? '',
        width: width ?? 0,
        height: height ?? 0,
        aspect_ratio: aspect_ratio ?? 0,
      );
}

extension BibleImageModelListToEntity on List<BibleImageModel> {
  List<BibleImageEntity> toListEntity() =>
      map((model) => model.toEntity()).toList();
}
