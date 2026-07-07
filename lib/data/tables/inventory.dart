import 'package:drift/drift.dart';
import 'product.dart';

@DataClassName('ProductInventory')
class ProductInventories extends Table {
  IntColumn get productId => integer().references(Products, #id)();
  IntColumn get quantity => integer()();

  @override
  Set<Column> get primaryKey => {productId};
}

@DataClassName('InventoryChange')
class InventoryChanges extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer().references(Products, #id)();
  RealColumn get quantity => real()();
  DateTimeColumn get timestamp => dateTime()();
}

