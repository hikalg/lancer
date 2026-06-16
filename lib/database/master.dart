import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast_io.dart';

Future<Database> masterDatabase = openDatabase();

/// Open a database. Default database filename is "fieldflow.db"
Future<Database> openDatabase([String path = "fieldflow.db"]) async {
  final appDocDir = await getApplicationDocumentsDirectory();
  await appDocDir.create(recursive: true);
  final databasePath = join(appDocDir.path, path);
  return await databaseFactoryIo.openDatabase(databasePath);
}

// database stores
class DatabaseStores {
  final _account = intMapStoreFactory.store('user'); // user settings
  final _customers = intMapStoreFactory.store('customers'); // customer list
  final _invoices = intMapStoreFactory.store('invoices'); // invoice list
  final _orders = intMapStoreFactory.store('orders'); // order list
  final _products = intMapStoreFactory.store('products'); // product list

  StoreRef<int, Map<String, Object?>> get account => _account;
  StoreRef<int, Map<String, Object?>> get customers => _customers;
  StoreRef<int, Map<String, Object?>> get invoices => _invoices;
  StoreRef<int, Map<String, Object?>> get orders => _orders;
  StoreRef<int, Map<String, Object?>> get products => _products;
}

