part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HotelsLoading extends HomeState {}

class HotelsLoadingMore extends HomeState {
  final List<HotelData> hotels;

  const HotelsLoadingMore({required this.hotels});

  @override
  List<Object?> get props => [hotels];
}

class HotelsLoaded extends HomeState {
  final List<HotelData> hotels;
  final bool hasMoreData;

  const HotelsLoaded({
    required this.hotels,
    this.hasMoreData = true,
  });

  @override
  List<Object?> get props => [hotels, hasMoreData];
}

class HotelsFailure extends HomeState {
  final String message;

  const HotelsFailure({required this.message});

  @override
  List<Object?> get props => [message];
}