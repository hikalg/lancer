import 'package:flutter/material.dart';

class InventoryView extends StatefulWidget {
  const InventoryView({super.key});

  @override
  State<InventoryView> createState() => InventoryViewState();
}

class InventoryViewState extends State<InventoryView> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: Icon(Icons.sell),
      title: Text("Inventory"),
      forceMaterialTransparency: true,
    ),
    body: Text("Order"),
  );
}
