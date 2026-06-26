import 'package:flutter/material.dart';

class OrderDetailsView extends StatefulWidget {
  const OrderDetailsView({super.key});

  @override
  State<OrderDetailsView> createState() => OrderDetailsViewState();
}

class OrderSummaryCard extends StatefulWidget {
  const OrderSummaryCard({super.key});

  @override
  State<OrderSummaryCard> createState() => OrderSummaryCardState();
}

class OrderBillingCard extends StatefulWidget {
  const OrderBillingCard({super.key});
  
  @override
  State<OrderBillingCard> createState() => OrderBillingCardState();
}

class OrderDetailsViewState extends State<OrderDetailsView> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Order {}")),
    body: Padding(
      padding: .symmetric(horizontal: 10, vertical: 10),
      child: Column(children: [const OrderSummaryCard()]),
    ),
  );
}

class OrderSummaryCardState extends State<OrderSummaryCard> {
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: .symmetric(horizontal: 15, vertical: 15),
      child: Center(
        child: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          children: [
            Text(
              "Order {orderId} - {dateTime}",
              style: TextStyle(color: Colors.grey),
            ),
            Text(
              "\$1000.00",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight(1000)),
            ),
            // Expanded(child: OrderBillingCard())
          ],
        ),
      ),
    ),
  );
}

class OrderBillingCardState extends State<OrderBillingCard> {
  @override
  Widget build(BuildContext context) => Expanded(child: Column(
    children: [
      Card(
        child: Text("Donald"),
      ),
      Card(
        child: Text("Trump"),
      )
    ],
  ));
}

void main() => runApp(MaterialApp(home: const OrderDetailsView()));
