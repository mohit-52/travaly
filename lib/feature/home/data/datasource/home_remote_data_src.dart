import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travaly/feature/home/data/datasource/home_api_service.dart';

import '../../../../core/network/api_error_handling.dart';
import '../models/hotels_response.dart';

typedef ResultFuture<T> = Future<Either<Failures, T>>;

class Failures {
  final String message;
  Failures([this.message = 'An Unexpected error occured']);
}

class HomeRemoteDataSource {
  final HomeApiService homeApiService;

  HomeRemoteDataSource({required this.homeApiService});

  ResultFuture<List<HotelData>> getHotels({
    String? hotelName,
    String? city,
    String? state,
    String? country,
    int page = 1,
  }) async {
    try {
      // Determine search type based on provided parameters
      String searchType = "byRandom";

      if (city != null && city.isNotEmpty) {
        searchType = "byCity";
      } else if (state != null && state.isNotEmpty) {
        searchType = "byState";
      } else if (country != null && country.isNotEmpty) {
        searchType = "byCountry";
      }

      // Pass the page parameter to the API
      final response = await homeApiService.getPopularStays(
        '71523fdd8d26f585315b4233e39d9263',
        'c1d9-6d0d-22f3-1bdb-cb26-e3a3-4b6f-4f51',
        'application/json',
        {
          "action": "popularStay",
          "popularStay": {
            "limit": 10,
            "page": page, // Dynamic page number
            "entityType": "Any",
            "filter": {
              "searchType": searchType,
              "searchTypeInfo": {
                "country": country ?? "",
                "state": state ?? "",
                "city": city ?? "",
              }
            },
            "currency": "INR"
          }
        },
      );

      if (response.responseCode == 200 && response.data != null) {
        // If hotelName filter is provided, filter the results locally
        List<HotelData> hotels = response.data ?? [];
        if (hotelName != null && hotelName.isNotEmpty) {
          hotels = hotels.where((hotel) {
            final name = hotel.propertyName.toLowerCase();
            return name.contains(hotelName.toLowerCase());
          }).toList();
        }
        return right(hotels);
      } else {
        return left(Failures(response.message ?? 'Could not fetch hotels.'));
      }
    } on DioException catch (dioException) {
      final errorMessage =
      ApiErrorHandling.handleDioException<HotelListResponse>(
        dioException,
            (json) => HotelListResponse.fromJson(json),
        defaultErrorMessage: 'Could not fetch hotels.',
      );
      log('hotels fetching error - $errorMessage');
      return left(Failures(errorMessage));
    } catch (e) {
      log(e.toString());
      return left(Failures('Something went wrong, could not fetch hotels.'));
    }
  }
}