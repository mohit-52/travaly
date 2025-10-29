import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:travaly/feature/home/data/repo/home_repo.dart';

import '../../data/models/hotels_response.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo repository;

  HomeCubit({required this.repository}) : super(HomeInitial());

  // Store current filters for pagination
  String? _currentHotelName;
  String? _currentCity;
  String? _currentState;
  String? _currentCountry;
  int _currentPage = 1;
  List<HotelData> _allHotels = [];
  bool _hasMoreData = true;

  Future<void> getHotels({
    String? hotelName,
    String? city,
    String? state,
    String? country,
    bool isRefresh = false,
  }) async {
    // If filters changed or refresh, reset pagination
    if (isRefresh ||
        hotelName != _currentHotelName ||
        city != _currentCity ||
        state != _currentState ||
        country != _currentCountry) {
      _currentPage = 1;
      _allHotels = [];
      _hasMoreData = true;
      _currentHotelName = hotelName;
      _currentCity = city;
      _currentState = state;
      _currentCountry = country;
    }

    // Don't load if no more data
    if (!_hasMoreData && !isRefresh) {
      return;
    }

    // Show loading state only on first load or refresh
    if (_currentPage == 1) {
      emit(HotelsLoading());
    } else {
      emit(HotelsLoadingMore(hotels: _allHotels));
    }

    final response = await repository.getHotels(
      hotelName: hotelName,
      city: city,
      state: state,
      country: country,
      page: _currentPage,
    );

    response.fold(
          (failure) {
        emit(HotelsFailure(message: failure.message));
        log("Get Hotels Failed: ${failure.message}");
      },
          (hotels) {
        if (hotels.isEmpty) {
          _hasMoreData = false;
        } else {
          _allHotels.addAll(hotels);
          _currentPage++;
        }
        emit(HotelsLoaded(
          hotels: _allHotels,
          hasMoreData: _hasMoreData,
        ));
      },
    );
  }

  Future<void> loadMoreHotels() async {
    if (!_hasMoreData) return;

    await getHotels(
      hotelName: _currentHotelName,
      city: _currentCity,
      state: _currentState,
      country: _currentCountry,
    );
  }

  void resetPagination() {
    _currentPage = 1;
    _allHotels = [];
    _hasMoreData = true;
    _currentHotelName = null;
    _currentCity = null;
    _currentState = null;
    _currentCountry = null;
  }
}