import 'package:injectable/injectable.dart';
import '../../../../app/base/usecase/base_use_case.dart';

import '../../../../data/data_sources/remotes/bible_api_service.dart';
import '../../../../data/models/bible/bible_language_respone_model.dart';
import '../repository/bible_repository.dart';

@Injectable()
class GetBibleLanduageUsecase
    extends BaseUseCase<BibleLanguageInput, BibleLanguageResponeModel> {
  final BibleRepository _BibleRepository;
  GetBibleLanduageUsecase(this._BibleRepository);

  @override
  Future<BibleLanguageResponeModel> excecute(BibleLanguageInput input) async {
    final respone = await _BibleRepository.getBibleLanguage(input);
    return respone;
  }
}
