import 'package:drift/drift.dart';

// Enums

enum AddressType {
  delivery,
  billing
}

@DataClassName('CustomerGroup')
class CustomerGroups extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(max: 128)();
}

@DataClassName('Customer')
class Customers extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get groupId => integer().references(CustomerGroups, #id)();
  TextColumn get name => text().withLength(max: 128)();
}

@DataClassName('Address')
class Addresses extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer().references(Customers, #id)();
  TextColumn get type => textEnum<AddressType>()();
  TextColumn get buildingName => text().withLength(max: 128)();
  TextColumn get street => text().withLength(max: 128)();
  TextColumn get suburb => text().withLength(max: 128)();
  TextColumn get state => text().withLength(max: 128)();
  TextColumn get postcode => text().withLength(min: 4, max: 4)();
}

@DataClassName('Contact')
class Contacts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer().references(Customers, #id)();
  TextColumn get name => text().withLength(max: 128)();
  TextColumn get phone => text().withLength(max: 128)();
  TextColumn get email => text().withLength(max: 128)();
}