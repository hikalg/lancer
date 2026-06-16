import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Product {
  final String productUuid;
  String productName;
  String productCode;
  String productDescription;
  double defaultPrice;

  // #region Constructors

  /// Default constructor for Product. UUID is generated when called.
  Product({
    required this.productName,
    required this.productCode,
    required this.productDescription,
    required this.defaultPrice,
  }) : productUuid = uuid.v4();

  // constructor when mapping queried data from db
  Product.withUuid({
    required this.productUuid,
    required this.productName,
    required this.productDescription,
    required this.productCode,
    required this.defaultPrice,
  });

  // #endregion

  // getter functions
  String get getUuid => productUuid;
  String get getName => productName;
  String get getCode => productCode;
  String get getDesc => productDescription;
  double get getPrice => defaultPrice;

  // setter functions
  void setProductName(String name) {
    productName = name;

    // debug print
    if (kDebugMode) {
      print("Product $getUuid name changed to $getName");
    }
  }

  void setProductDescription(String desc) {
    productDescription = desc;

    if (kDebugMode) {
      print("Product $getUuid description updated to \n $getDesc");
    }
  }

  void setProductCode(String code) {
    productCode = code;

    // debug print
    if (kDebugMode) {
      print("Product $getUuid code changed to $getCode");
    }
  }

  void setDefaultPrice(double price) {
    defaultPrice = price;

    // debug print
    if (kDebugMode) {
      print("Product $getUuid price changed to $getPrice");
    }
  }

  // map functions
  Map<String, dynamic> toMap() => {
    'productUuid': getUuid,
    'productName': getName,
    'productCode': getCode,
    'productDesc': getDesc,
    'defaultPrice': getPrice,
  };

  factory Product.fromMap(Map<String, dynamic> map) => Product(
    productName: map["productName"],
    productCode: map["productCode"],
    productDescription: map["productDescription"],
    defaultPrice: map["defaultPrice"],
  );

  factory Product.fromMapFromExisting(Map<String, dynamic> map) =>
      Product.withUuid(
        productUuid: map['productUuid'],
        productName: map["productName"],
        productCode: map["productCode"],
        productDescription: map["productDescription"],
        defaultPrice: map["defaultPrice"],
      );
}
