import 'package:freezed_annotation/freezed_annotation.dart';

part 'bible_verse_of_the_days_enity.freezed.dart';
part 'bible_verse_of_the_days_enity.g.dart';

@freezed
class BibleVerseOfTheDaysEnity with _$BibleVerseOfTheDaysEnity {
  const factory BibleVerseOfTheDaysEnity({
    @Default(1) int day,
    @Default('') String passage_id,
    @Default('') String image_id,
  }) = _BibleVerseOfTheDaysEnity;
  factory BibleVerseOfTheDaysEnity.fromJson(Map<String, dynamic> json) =>
      _$BibleVerseOfTheDaysEnityFromJson(json);
}
