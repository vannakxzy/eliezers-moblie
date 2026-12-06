part of 'bible_language_bloc.dart';

class BibleLanguageEvent extends BaseEvent {}

@freezed
class Initpage extends BibleLanguageEvent with _$Initpage {
  const factory Initpage() = _Initpage;
}

@freezed
class Refreshpage extends BibleLanguageEvent with _$Refreshpage {
  const factory Refreshpage(int index) = _Refreshpage;
}
