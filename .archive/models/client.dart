// import 'package:flutter/foundation.dart';
import 'package:lancer/misc.dart';

class Address {
  String buildingName;
  String unitNumber;
  String streetAddress;
  String suburb;
  String postcode;
  String state;
  String country;
  List<String>? annotations;

  Address({
    this.buildingName = "",
    this.unitNumber = "",
    required this.streetAddress,
    required this.suburb,
    required this.postcode,
    required this.state,
    required this.country,
  });

  String get getBuilding => buildingName;
  String get getUnit => unitNumber;
  String get getStreet => streetAddress;
  String get getSuburb => suburb;
  String get getPostcode => postcode;
  String get getState => state;
  String get getCountry => country;
  List<String>? get getAnnotations => annotations;
}

class Client {
  String clientId;
  String clientName;
  Address? clientAddress;
  String? clientEmail;
  String? clientPhoneNumber;

  Client({required this.clientName}) : clientId = getRandomString(10);
}
