import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/widgets.dart';



void launchDatabase() async {
  WidgetsFlutterBinding.ensureInitialized();
  openDatabase(
    join(await getDatabasesPath(), 'master.db'),
    onCreate: (db, version) => db.execute(""));
}

void unlaunchDatabase() {
  
}

void readFromTable() async {

}

void writeToTable() async {

}