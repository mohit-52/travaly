// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hotels_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HotelListResponse _$HotelListResponseFromJson(Map<String, dynamic> json) =>
    HotelListResponse(
      status: json['status'] as bool,
      message: json['message'] as String,
      responseCode: (json['responseCode'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => HotelData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HotelListResponseToJson(HotelListResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'responseCode': instance.responseCode,
      'data': instance.data,
    };

HotelData _$HotelDataFromJson(Map<String, dynamic> json) => HotelData(
  propertyName: json['propertyName'] as String,
  propertyStar: (json['propertyStar'] as num).toInt(),
  propertyImage: json['propertyImage'] as String,
  propertyCode: json['propertyCode'] as String,
  propertyType: json['propertyType'] as String,
  propertyPoliciesAndAmmenities: json['propertyPoliciesAndAmmenities'] == null
      ? null
      : PropertyPoliciesAndAmenities.fromJson(
          json['propertyPoliciesAndAmmenities'] as Map<String, dynamic>,
        ),
  markedPrice: json['markedPrice'] == null
      ? null
      : PriceDetail.fromJson(json['markedPrice'] as Map<String, dynamic>),
  staticPrice: json['staticPrice'] == null
      ? null
      : PriceDetail.fromJson(json['staticPrice'] as Map<String, dynamic>),
  googleReview: json['googleReview'] == null
      ? null
      : GoogleReview.fromJson(json['googleReview'] as Map<String, dynamic>),
  propertyUrl: json['propertyUrl'] as String,
  propertyAddress: json['propertyAddress'] == null
      ? null
      : PropertyAddress.fromJson(
          json['propertyAddress'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$HotelDataToJson(HotelData instance) => <String, dynamic>{
  'propertyName': instance.propertyName,
  'propertyStar': instance.propertyStar,
  'propertyImage': instance.propertyImage,
  'propertyCode': instance.propertyCode,
  'propertyType': instance.propertyType,
  'propertyPoliciesAndAmmenities': instance.propertyPoliciesAndAmmenities,
  'markedPrice': instance.markedPrice,
  'staticPrice': instance.staticPrice,
  'googleReview': instance.googleReview,
  'propertyUrl': instance.propertyUrl,
  'propertyAddress': instance.propertyAddress,
};

PropertyPoliciesAndAmenities _$PropertyPoliciesAndAmenitiesFromJson(
  Map<String, dynamic> json,
) => PropertyPoliciesAndAmenities(
  present: json['present'] as bool,
  data: json['data'] == null
      ? null
      : PropertyPolicyData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PropertyPoliciesAndAmenitiesToJson(
  PropertyPoliciesAndAmenities instance,
) => <String, dynamic>{'present': instance.present, 'data': instance.data};

PropertyPolicyData _$PropertyPolicyDataFromJson(Map<String, dynamic> json) =>
    PropertyPolicyData(
      cancelPolicy: json['cancelPolicy'] as String?,
      refundPolicy: json['refundPolicy'] as String?,
      childPolicy: json['childPolicy'] as String?,
      damagePolicy: json['damagePolicy'] as String?,
      propertyRestriction: json['propertyRestriction'] as String?,
      petsAllowed: json['petsAllowed'] as bool?,
      coupleFriendly: json['coupleFriendly'] as bool?,
      suitableForChildren: json['suitableForChildren'] as bool?,
      bachularsAllowed: json['bachularsAllowed'] as bool?,
      freeWifi: json['freeWifi'] as bool?,
      freeCancellation: json['freeCancellation'] as bool?,
      payAtHotel: json['payAtHotel'] as bool?,
      payNow: json['payNow'] as bool?,
      lastUpdatedOn: json['lastUpdatedOn'] as String?,
    );

Map<String, dynamic> _$PropertyPolicyDataToJson(PropertyPolicyData instance) =>
    <String, dynamic>{
      'cancelPolicy': instance.cancelPolicy,
      'refundPolicy': instance.refundPolicy,
      'childPolicy': instance.childPolicy,
      'damagePolicy': instance.damagePolicy,
      'propertyRestriction': instance.propertyRestriction,
      'petsAllowed': instance.petsAllowed,
      'coupleFriendly': instance.coupleFriendly,
      'suitableForChildren': instance.suitableForChildren,
      'bachularsAllowed': instance.bachularsAllowed,
      'freeWifi': instance.freeWifi,
      'freeCancellation': instance.freeCancellation,
      'payAtHotel': instance.payAtHotel,
      'payNow': instance.payNow,
      'lastUpdatedOn': instance.lastUpdatedOn,
    };

PriceDetail _$PriceDetailFromJson(Map<String, dynamic> json) => PriceDetail(
  amount: (json['amount'] as num).toDouble(),
  displayAmount: json['displayAmount'] as String,
  currencyAmount: json['currencyAmount'] as String,
  currencySymbol: json['currencySymbol'] as String,
);

Map<String, dynamic> _$PriceDetailToJson(PriceDetail instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'displayAmount': instance.displayAmount,
      'currencyAmount': instance.currencyAmount,
      'currencySymbol': instance.currencySymbol,
    };

GoogleReview _$GoogleReviewFromJson(Map<String, dynamic> json) => GoogleReview(
  reviewPresent: json['reviewPresent'] as bool,
  data: json['data'] == null
      ? null
      : GoogleReviewData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GoogleReviewToJson(GoogleReview instance) =>
    <String, dynamic>{
      'reviewPresent': instance.reviewPresent,
      'data': instance.data,
    };

GoogleReviewData _$GoogleReviewDataFromJson(Map<String, dynamic> json) =>
    GoogleReviewData(
      overallRating: (json['overallRating'] as num).toDouble(),
      totalUserRating: (json['totalUserRating'] as num).toInt(),
      withoutDecimal: (json['withoutDecimal'] as num).toInt(),
    );

Map<String, dynamic> _$GoogleReviewDataToJson(GoogleReviewData instance) =>
    <String, dynamic>{
      'overallRating': instance.overallRating,
      'totalUserRating': instance.totalUserRating,
      'withoutDecimal': instance.withoutDecimal,
    };

PropertyAddress _$PropertyAddressFromJson(Map<String, dynamic> json) =>
    PropertyAddress(
      street: json['street'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      country: json['country'] as String,
      zipcode: json['zipcode'] as String,
      mapAddress: json['map_address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$PropertyAddressToJson(PropertyAddress instance) =>
    <String, dynamic>{
      'street': instance.street,
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'zipcode': instance.zipcode,
      'map_address': instance.mapAddress,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
