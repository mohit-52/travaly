import 'package:travaly/feature/home/data/datasource/home_remote_data_src.dart';
import 'package:travaly/feature/home/data/models/hotels_response.dart';

class HomeRepo {
  HomeRemoteDataSource homeRemoteDataSource;

  HomeRepo({required this.homeRemoteDataSource});

  ResultFuture<List<HotelData>> getHotels({
    String? hotelName,
    String? city,
    String? state,
    String? country,
    int page = 1,
  }) async {
    return await homeRemoteDataSource.getHotels(
      hotelName: hotelName,
      city: city,
      state: state,
      country: country,
      page: page,
    );
  }
}