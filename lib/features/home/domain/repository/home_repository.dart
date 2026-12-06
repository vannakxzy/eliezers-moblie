import '../../../../data/models/bible/bible_image_model.dart';
import '../../../../data/models/bible/bible_image_response_model.dart';
import '../../../../data/models/bible/bible_vers_of_days_model.dart';

abstract class HomeRepository {
  Future<BibleVersOfDaysModel> getVersOfDay(int day);
  Future<BibleImageResponseModel> getBibleImage(String passage_id);
}