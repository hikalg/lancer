import 'package:flutter/material.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => TodayViewState();
}

class TodayViewState extends State<OrdersView> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: Icon(Icons.sell),
      title: Text("Orders"),
      forceMaterialTransparency: true,
    ),
    body: Text("Order"),
  );
}
