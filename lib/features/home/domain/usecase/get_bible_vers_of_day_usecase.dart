import 'package:injectable/injectable.dart';
import '../../../../app/base/usecase/base_use_case.dart';

import '../../../../data/models/bible/bible_vers_of_days_model.dart';
import '../../../home/domain/repository/home_repository.dart';

@Injectable()
class GetBibleVersOfDayUseCase extends BaseUseCase<int, BibleVersOfDaysModel> {
  final HomeRepository _homeRepository;
  GetBibleVersOfDayUseCase(this._homeRepository);

  @override
  Future<BibleVersOfDaysModel> excecute(int input) async {
    final response = await _homeRepository.getVersOfDay(input);
    return response;
  }
}
