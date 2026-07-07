import 'package:drift/drift.dart';

import 'tables/customer.dart';
import 'tables/order.dart';
import 'tables/payment.dart';
import 'tables/product.dart';
import 'tables/inventory.dart';
import 'tables/pricing.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    Customers,
    CustomerGroups,
    Addresses,
    Orders,
    OrderItems,
    ServiceItems,
    Payments,
    PaymentAccounts,
    Products,
    Contacts,
    ProductInventories,
    InventoryChanges,
    Services,
    ProductPrices,
    ServicePrices,
    PriceCodes,
  ],
)
class Database extends _$Database {
  Database(super.e);

  @override
  int get schemaVersion => 1;
}
