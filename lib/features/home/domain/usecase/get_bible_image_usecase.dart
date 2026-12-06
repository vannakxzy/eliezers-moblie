import 'package:injectable/injectable.dart';
import '../../../../app/base/usecase/base_use_case.dart';

import '../../../../data/models/bible/bible_image_response_model.dart';
import '../../../home/domain/repository/home_repository.dart';

@Injectable()
class GetBibleImageUsecase
    extends BaseUseCase<String, BibleImageResponseModel> {
  final HomeRepository _homeRepository;
  GetBibleImageUsecase(this._homeRepository);

  @override
  Future<BibleImageResponseModel> excecute(String input) async {
    final response = await _homeRepository.getBibleImage(input);
    return response;
  }
}
