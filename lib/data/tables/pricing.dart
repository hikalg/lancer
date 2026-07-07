import 'package:drift/drift.dart';
import 'product.dart';

@DataClassName('PriceCode')
class PriceCodes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(max: 128)();
  TextColumn get description => text()();
}

@DataClassName('ProductPrice')
class ProductPrices extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer().references(Products, #id)();
  IntColumn get priceCodeId => integer().references(PriceCodes, #id)();
  RealColumn get price => real()();
}

@DataClassName('ServicePrice')
class ServicePrices extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get serviceId => integer().references(Services, #id)();
  IntColumn get priceCodeId => integer().references(PriceCodes, #id)();
  RealColumn get price => real()();
}