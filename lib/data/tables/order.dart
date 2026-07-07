import 'package:drift/drift.dart';
import 'product.dart';
import 'customer.dart';

enum OrderStatus { pending, shipped, completed, cancelled }

@DataClassName('Order')
class Orders extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer().references(Customers, #id)();
  DateTimeColumn get orderDate => dateTime()();
  TextColumn get status => textEnum<OrderStatus>()();
}

@DataClassName('OrderItem')
class OrderItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get orderId => integer().references(Orders, #id)();
  IntColumn get productId => integer().references(Products, #id)();
  RealColumn get quantity => real()();
  RealColumn get unitPrice => real()();
}

@DataClassName('ServiceItem')
class ServiceItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get orderId => integer().references(Orders, #id)();
  IntColumn get serviceId => integer().references(Services, #id)();
  RealColumn get quantity => real()();
  RealColumn get unitPrice => real()();
}