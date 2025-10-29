import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:travaly/feature/home/data/models/hotels_response.dart';

part 'home_api_service.g.dart';

@RestApi()
abstract class HomeApiService {
  factory HomeApiService(Dio dio, {String baseUrl}) = _HomeApiService;

  /// Fetch popular stays by city, state, and country
  @POST('/public/v1/')
  Future<HotelListResponse> getPopularStays(
      @Header("authtoken") String authToken,
      @Header("visitortoken") String visitorToken,
      @Header("Content-Type") String contentType,
      @Body() Map<String, dynamic> requestBody,
      );
}