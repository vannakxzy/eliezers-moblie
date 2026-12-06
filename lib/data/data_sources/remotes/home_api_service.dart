import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/constants/api_constants.dart';
import '../../models/bible/bible_image_model.dart';
import '../../models/bible/bible_image_response_model.dart';
import '../../models/bible/bible_vers_of_days_model.dart';

part 'home_api_service.g.dart';


@LazySingleton()
@RestApi()
abstract class HomeApiService{
  @FactoryMethod()
  factory HomeApiService(@Named('bible') Dio dio) = _HomeApiService;
  @GET('${ApiEndpoints.bibleVersOfDay}/{day}?language_ranges[]=en')
  Future<BibleVersOfDaysModel> getVerOfDay({@Path('day') required int day});
  @GET(ApiEndpoints.bibleImage)
  Future<BibleImageResponseModel> getBibleImage({
    @Query('language_ranges[]') String language = 'en',
    @Query('passage_id') required String passageId,
  });
}

