import 'package:flutter/material.dart';

class DatabaseAddDataScreen extends StatefulWidget {
  const DatabaseAddDataScreen({super.key});

  @override
  State<DatabaseAddDataScreen> createState() => _DatabaseAddState();
}

class FormController {
  final TextEditingController topField = TextEditingController();
  final TextEditingController bottomField = TextEditingController();
}

class _DatabaseAddState extends State<DatabaseAddDataScreen> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text("Sembast Database"),
    ),
  );
}