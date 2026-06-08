import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum PriceUnit { unit, weight }

class Product {
  final String productUuid;
  final String productName;
  final String productCode;
  final double pricePerUnit;
  final Enum unitCompute;
  final int defaultPriceCode;

  Product({
    required this.productName,
    required this.productCode,
    required this.pricePerUnit,
  }) : productUuid = uuid.v4(),
       defaultPriceCode = 0,
       unitCompute = PriceUnit.unit;
}
