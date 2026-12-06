part of 'bible_language_bloc.dart';

@freezed
class BibleLanguageState extends BaseState with _$BibleLanguageState {
  const factory BibleLanguageState({
    @Default(false) bool islorading,
    @Default([]) List<BibleLanguageEntity> bibleLanduage,
    @Default('') String pageToken,
    @Default(false) bool isMorePage,
    @Default(0) int page,
  }) = _Initial;
}
