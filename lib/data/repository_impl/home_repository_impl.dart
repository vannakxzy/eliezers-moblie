import 'package:injectable/injectable.dart';

import '../../features/home/domain/repository/home_repository.dart';
import '../data_sources/remotes/home_api_service.dart';
import '../models/bible/bible_image_model.dart';
import '../models/bible/bible_image_response_model.dart';
import '../models/bible/bible_vers_of_days_model.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository{
  final HomeApiService _apiService;
  HomeRepositoryImpl(this._apiService);

  @override
  Future<BibleVersOfDaysModel> getVersOfDay(int day) async {
    final respone = await _apiService.getVerOfDay(day: day);
    return respone;
  }

  @override
  Future<BibleImageResponseModel> getBibleImage(String passage_id) async {
    final response = await _apiService.getBibleImage(passageId: passage_id);
    return response;
  }
}