import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Product {
  final String _productUuid;
  String _productName;
  String _productCode;
  double _defaultPrice;

  Product({
    required this._productName,
    required this._productCode,
    required this._defaultPrice,
  }) : _productUuid = uuid.v4();

  // getter functions
  String get getUuid => _productUuid;
  String get getName => _productName;
  String get getCode => _productCode;
  double get getPrice => _defaultPrice;

  // setter functions
  void setProductName (String name) {
    _productName = name;

    // debug print
    if (kDebugMode) {
      print("Product $getUuid() name changed to $getName()");
    }
  }

  void setProductCode (String code) {
    _productCode = code;

    // debug print
    if (kDebugMode) {
      print("Product $getUuid code changed to $getCode");
    }
  }

  void setDefaultPrice (double price) {
    _defaultPrice = price;

    // debug print
    if (kDebugMode) {
      print("Product $getUuid price changed to $getPrice");
    }
  }
}
