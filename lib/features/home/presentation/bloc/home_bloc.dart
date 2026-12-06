import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../app/base/bloc/bloc.dart';
import '../../../../data/models/bible/bible_image_model.dart';
import '../../../bible/domain/entities/bible_image_entity.dart';
import '../../../bible/domain/usecase/get_passage_bible_usecase.dart';
import '../../domain/usecase/get_bible_image_usecase.dart';
import '../../domain/usecase/get_bible_vers_of_day_usecase.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

@Injectable()
class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  HomeBloc(this._getBibleImageUsecase, this._getBibleVersOfDayUseCase,
      this._getPassageBibleUsecase)
      : super(const _Initial()) {
    on<InitPage>(_initPage);
  }
  final GetBibleVersOfDayUseCase _getBibleVersOfDayUseCase;
  final GetBibleImageUsecase _getBibleImageUsecase;
  final GetPassageBibleUsecase _getPassageBibleUsecase;

  FutureOr<void> _initPage(InitPage event, Emitter<HomeState> emit) async {
    final now = DateTime.now();
    int dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays + 1;
    await runAppCatching(
      () async {
        try {
          emit(state.copyWith(isLoading: true));
          final verOfDayResponse =
              await _getBibleVersOfDayUseCase.excecute(dayOfYear);
          final passageOfdayReponse = await _getPassageBibleUsecase.excecute(
            GetPassageBibleParams(
                bibleId: 111,
                passageId: verOfDayResponse.passage_id.toString(),
                format: "text"),
          );

          final imageReponse = await _getBibleImageUsecase
              .excecute(verOfDayResponse.passage_id.toString());
          emit(state.copyWith(isLoading: false));
          emit(state.copyWith(
              versOfDay: passageOfdayReponse.content.toString(),
              bibleImagelist: imageReponse.data!.toListEntity()));
        } catch (error) {
          debugPrint("error $error");
        }
      },
    );
  }
}
