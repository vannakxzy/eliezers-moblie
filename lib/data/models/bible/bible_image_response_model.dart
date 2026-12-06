import 'package:json_annotation/json_annotation.dart';

import '../../../features/bible/domain/entities/bible_image_entity.dart';
import 'bible_image_model.dart';

part 'bible_image_response_model.g.dart';

@JsonSerializable()
class BibleImageResponseModel {
  BibleImageResponseModel({
    this.data,
  });

  List<BibleImageModel>? data;

  factory BibleImageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BibleImageResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$BibleImageResponseModelToJson(this);
}

extension BibleImageResponseModelToEntity on BibleImageResponseModel {
  List<BibleImageEntity> toEntity() => data?.toListEntity() ?? [];
}
