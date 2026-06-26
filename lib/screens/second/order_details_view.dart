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

class OrderTimeCard extends StatefulWidget {
  const OrderTimeCard({super.key});

  @override
  State<OrderTimeCard> createState() => OrderTimeCardState();
}

class OrderDetailsViewState extends State<OrderDetailsView> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text("Order {}"),
      actions: [
        IconButton(onPressed: () {}, icon: Icon(Icons.edit)),
        IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
      ],
    ),
    body: Padding(
      padding: .symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          const OrderTimeCard(),
          const OrderSummaryCard(),
          Row(children: [Text("Test")]),
        ],
      ),
    ),
    floatingActionButton: Wrap(
      children: [
        Padding(
          padding: .symmetric(horizontal: 10),
          child: FloatingActionButton.extended(
            onPressed: () {},
            label: Text("Order Actions"),
            icon: Icon(Icons.ios_share),
            heroTag: "exportInvoice",
          ),
        ),

        Padding(
          padding: .symmetric(horizontal: 10),
          child: FloatingActionButton.extended(
            onPressed: () {},
            backgroundColor: Color.fromARGB(255, 103, 80, 164),
            icon: Icon(Icons.check, color: Colors.white),
            label: Text("Mark Complete", style: TextStyle(color: Colors.white)),
            heroTag: "markComplete",
          ),
        ),

        Padding(
          padding: .symmetric(horizontal: 10),
          child: FloatingActionButton.extended(
            onPressed: () {},
            icon: Icon(Icons.add),
            label: Text("Quick Add"),
            heroTag: "quickAdd",
          ),
        ),
      ],
    ),
    floatingActionButtonLocation: .centerFloat,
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
            Wrap(
              children: [Chip(label: Text("QDE108X"), avatar: Icon(Icons.confirmation_num),)],
            ),
            Text(
              "\$1000.00",
              style: TextStyle(fontSize: 45, fontWeight: FontWeight(600)),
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
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Card(child: Text("Donald")),
        Card(child: Text("Trump")),
      ],
    ),
  );
}

class OrderTimeCardState extends State<OrderTimeCard> {
  @override
  Widget build(BuildContext context) => Card(
    surfaceTintColor: Colors.red,
    child: Padding(
      padding: .symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.access_time_filled, size: 18),
              Padding(
                padding: .symmetric(horizontal: 5),
                child: Text(
                  "COMPLETE ORDER WITHIN",
                  style: TextStyle(
                    fontSize: 18,
                    letterSpacing: 1.25,
                    fontWeight: FontWeight(750),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                "45 mins 12 seconds",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight(750)),
              ),
            ],
          ),

          Row(
            mainAxisAlignment: .end,
            children: [
              TextButton.icon(
                onPressed: () {},
                label: const Text("EXTEND ORDER"),
                icon: Icon(Icons.more_time),
              ),
              TextButton.icon(
                onPressed: () {},
                label: const Text("DELAY ORDER"),
                icon: Icon(Icons.warning),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

void main() => runApp(MaterialApp(home: const OrderDetailsView()));
