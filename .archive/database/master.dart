import 'package:drift/drift.dart';

class Customer extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(max: 128)();
  TextColumn get phone => text().withLength(max: 13)();
  TextColumn get email => text().nullable()();
}

class Order extends Table {
  IntColumn get orderId => integer().autoIncrement()();
  IntColumn get customerId => integer().autoIncrement()();
}

class 
