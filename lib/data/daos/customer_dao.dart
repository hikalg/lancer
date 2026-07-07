import 'package:drift/drift.dart';
import '../tables/customer.dart';
import '../database.dart';

part 'customer_dao.g.dart';

@DriftAccessor(tables: [Customers])
class CustomersDao extends DatabaseAccessor<Database> with _$CustomersDaoMixin {
  CustomersDao(super.attachedDatabase);

  Stream<List<Customer>> findCustomerByName(String? name) {
    final query = select(customers).where((tbl) => tbl.name.like('%$name%'));
    return query.watch();
  }
}
