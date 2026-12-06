import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../app/base/bloc/base_bloc.dart';
import '../../../../../../app/base/bloc/base_event.dart';
import '../../../../../../app/base/bloc/base_state.dart';
import '../../../../../../data/data_sources/remotes/bible_api_service.dart';
import '../../../../domain/entities/bible_language_entity.dart';
import '../../../../domain/usecase/get_bible_landuage_usecase.dart';
part 'bible_language_event.dart';
part 'bible_language_state.dart';
part 'bible_language_bloc.freezed.dart';

@Injectable()
class BibleLanguageBloc
    extends BaseBloc<BibleLanguageEvent, BibleLanguageState> {
  BibleLanguageBloc(this._getBibleLanduageUsecase) : super(_Initial()) {
    on<Initpage>(_initPage);
  }
  final GetBibleLanduageUsecase _getBibleLanduageUsecase;

  FutureOr<void> _initPage(
      Initpage event, Emitter<BibleLanguageState> emit) async {
    await runAppCatching(
      () async {
        final respone = await _getBibleLanduageUsecase
            .excecute(BibleLanguageInput(page_token: "'"));
      },
    );
  }
}
