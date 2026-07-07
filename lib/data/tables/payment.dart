import 'package:drift/drift.dart';
import 'customer.dart';

enum PaymentStatus { pending, approved, denied, refunded }

@DataClassName('PaymentAccount')
class PaymentAccounts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer().references(Customers, #id)();
  RealColumn get balance => real()();
  DateTimeColumn get accountDate => dateTime()(); // each account is assigned a different date
}

@DataClassName('Payment')
class Payments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(PaymentAccounts, #id)();
  RealColumn get amount => real()();
  DateTimeColumn get paymentDate => dateTime()();
  TextColumn get status => textEnum<PaymentStatus>()();
}
