import 'package:json_annotation/json_annotation.dart';

import '../../../features/bible/domain/entities/bible_verse_of_the_days_enity.dart';

part 'bible_vers_of_days_model.g.dart';

@JsonSerializable()
class BibleVersOfDaysModel {
  BibleVersOfDaysModel({
    this.day,
    this.passage_id,
    this.image_id,
  });

  int? day;
  String? image_id;
  String? passage_id;

  factory BibleVersOfDaysModel.fromJson(Map<String, dynamic> json) =>
      _$BibleVersOfDaysModelFromJson(json);
}

extension BibleVersOfDaysModelToEntity on BibleVersOfDaysModel {
  BibleVerseOfTheDaysEnity toEntity() => BibleVerseOfTheDaysEnity(
        day: day ?? 1,
        passage_id: passage_id ?? '',
        image_id: image_id ?? '',
      );
}

extension BibleVersOfDaysModelListToEntity on List<BibleVersOfDaysModel> {
  List<BibleVerseOfTheDaysEnity> toListEntity() =>
      map((model) => model.toEntity()).toList();
}
