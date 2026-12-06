part of 'home_bloc.dart';

@freezed
class HomeState extends BaseState with _$HomeState {
  const factory HomeState({
    @Default(false) bool isLoading,
    @Default('') String bibleImage,
    @Default('') String versOfDay,
    @Default([]) List<BibleImageEntity> bibleImagelist,
  }) = _Initial;
}
