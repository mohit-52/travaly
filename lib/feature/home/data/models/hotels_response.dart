import 'package:json_annotation/json_annotation.dart';

import '../../../../core/network/api_error_handling.dart';

part 'hotels_response.g.dart';

@JsonSerializable()
class HotelListResponse extends HasMessage {
  final bool status;
  @override
  final String message;

  @JsonKey(name: 'responseCode')
  final int? responseCode;

  final List<HotelData>? data;

  HotelListResponse({
    required this.status,
    required this.message,
    this.responseCode,
    required this.data,
  });

  factory HotelListResponse.fromJson(Map<String, dynamic> json) =>
      _$HotelListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HotelListResponseToJson(this);
}

@JsonSerializable()
class HotelData {
  final String propertyName;
  final int propertyStar;
  final String propertyImage;
  final String propertyCode;
  final String propertyType;
  final PropertyPoliciesAndAmenities? propertyPoliciesAndAmmenities;
  final PriceDetail? markedPrice;
  final PriceDetail? staticPrice;
  final GoogleReview? googleReview;
  final String propertyUrl;
  final PropertyAddress? propertyAddress;

  HotelData({
    required this.propertyName,
    required this.propertyStar,
    required this.propertyImage,
    required this.propertyCode,
    required this.propertyType,
    this.propertyPoliciesAndAmmenities,
    this.markedPrice,
    this.staticPrice,
    this.googleReview,
    required this.propertyUrl,
    this.propertyAddress,
  });

  factory HotelData.fromJson(Map<String, dynamic> json) =>
      _$HotelDataFromJson(json);

  Map<String, dynamic> toJson() => _$HotelDataToJson(this);
}

@JsonSerializable()
class PropertyPoliciesAndAmenities {
  final bool present;
  final PropertyPolicyData? data;

  PropertyPoliciesAndAmenities({
    required this.present,
    required this.data,
  });

  factory PropertyPoliciesAndAmenities.fromJson(Map<String, dynamic> json) =>
      _$PropertyPoliciesAndAmenitiesFromJson(json);

  Map<String, dynamic> toJson() => _$PropertyPoliciesAndAmenitiesToJson(this);
}

@JsonSerializable()
class PropertyPolicyData {
  final String? cancelPolicy;
  final String? refundPolicy;
  final String? childPolicy;
  final String? damagePolicy;
  final String? propertyRestriction;
  final bool? petsAllowed;
  final bool? coupleFriendly;
  final bool? suitableForChildren;
  final bool? bachularsAllowed;
  final bool? freeWifi;
  final bool? freeCancellation;
  final bool? payAtHotel;
  final bool? payNow;

  @JsonKey(name: 'lastUpdatedOn')
  final String? lastUpdatedOn;

  PropertyPolicyData({
    this.cancelPolicy,
    this.refundPolicy,
    this.childPolicy,
    this.damagePolicy,
    this.propertyRestriction,
    this.petsAllowed,
    this.coupleFriendly,
    this.suitableForChildren,
    this.bachularsAllowed,
    this.freeWifi,
    this.freeCancellation,
    this.payAtHotel,
    this.payNow,
    this.lastUpdatedOn,
  });

  factory PropertyPolicyData.fromJson(Map<String, dynamic> json) =>
      _$PropertyPolicyDataFromJson(json);

  Map<String, dynamic> toJson() => _$PropertyPolicyDataToJson(this);
}

@JsonSerializable()
class PriceDetail {
  final double amount;
  final String displayAmount;
  final String currencyAmount;
  final String currencySymbol;

  PriceDetail({
    required this.amount,
    required this.displayAmount,
    required this.currencyAmount,
    required this.currencySymbol,
  });

  factory PriceDetail.fromJson(Map<String, dynamic> json) =>
      _$PriceDetailFromJson(json);

  Map<String, dynamic> toJson() => _$PriceDetailToJson(this);
}

@JsonSerializable()
class GoogleReview {
  final bool reviewPresent;
  final GoogleReviewData? data;

  GoogleReview({
    required this.reviewPresent,
    this.data,
  });

  factory GoogleReview.fromJson(Map<String, dynamic> json) =>
      _$GoogleReviewFromJson(json);

  Map<String, dynamic> toJson() => _$GoogleReviewToJson(this);
}

@JsonSerializable()
class GoogleReviewData {
  final double overallRating;
  final int totalUserRating;
  final int withoutDecimal;

  GoogleReviewData({
    required this.overallRating,
    required this.totalUserRating,
    required this.withoutDecimal,
  });

  factory GoogleReviewData.fromJson(Map<String, dynamic> json) =>
      _$GoogleReviewDataFromJson(json);

  Map<String, dynamic> toJson() => _$GoogleReviewDataToJson(this);
}

@JsonSerializable()
class PropertyAddress {
  final String street;
  final String city;
  final String state;
  final String country;
  final String zipcode;

  @JsonKey(name: 'map_address')
  final String mapAddress;

  final double latitude;
  final double longitude;

  PropertyAddress({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.zipcode,
    required this.mapAddress,
    required this.latitude,
    required this.longitude,
  });

  factory PropertyAddress.fromJson(Map<String, dynamic> json) =>
      _$PropertyAddressFromJson(json);

  Map<String, dynamic> toJson() => _$PropertyAddressToJson(this);
}
