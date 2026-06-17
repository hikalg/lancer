import 'package:flutter/material.dart';
import 'package:fieldflow/models/order.dart';
import 'package:fieldflow/screens/widgets/lists.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => OrdersViewState();
}

class ActiveOrdersView extends StatefulWidget {
  const ActiveOrdersView({super.key});

  @override
  State<StatefulWidget> createState() => ActiveOrdersViewState();
}

class UpcomingOrdersView extends StatefulWidget {
  const UpcomingOrdersView({super.key});

  @override
  State<StatefulWidget> createState() => UpcomingOrdersViewState();
}

class CompletedOrdersView extends StatefulWidget {
  const CompletedOrdersView({super.key});

  @override
  State<StatefulWidget> createState() => CompletedOrdersViewState();
}

class OrdersViewState extends State<OrdersView> {
  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 3,
    initialIndex: 0,
    child: Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.shopping_basket),
        title: Text("Orders"),
        bottom: TabBar(
          dividerColor: Colors.transparent,
          tabs: [
            Tab(text: "Active"),
            Tab(text: "Upcoming"),
            Tab(text: "Completed"),
          ],
        ),
      ),
      body: const TabBarView(
        children: [
          ActiveOrdersView(),
          UpcomingOrdersView(),
          CompletedOrdersView(),
        ],
      ),
    ),
  );
}

class ActiveOrdersViewState extends State<StatefulWidget> {
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: .min,
    children: [
      Row(
        mainAxisAlignment: .end,
        children: [
          TextButton.icon(
            onPressed: () {},
            label: Text("Sort"),
            icon: Icon(Icons.sort),
          ),

          TextButton.icon(
            onPressed: () {},
            label: Text("Filter"),
            icon: Icon(Icons.filter_alt),
          ),
        ],
      ),
    ],
  );
}

class UpcomingOrdersViewState extends State<StatefulWidget> {
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: .min,
    children: [
      Row(
        mainAxisAlignment: .end,
        children: [
          TextButton.icon(
            onPressed: () {},
            label: Text("Sort"),
            icon: Icon(Icons.sort),
          ),

          TextButton.icon(
            onPressed: () {},
            label: Text("Filter"),
            icon: Icon(Icons.filter_alt),
          ),
        ],
      ),
    ],
  );
}

class CompletedOrdersViewState extends State<StatefulWidget> {
  List<Order> allOrders = [Order(customerId: "1000")];

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: .min,
    children: [
      Row(
        mainAxisAlignment: .end,
        children: [
          TextButton.icon(
            onPressed: () {},
            label: Text("Sort"),
            icon: Icon(Icons.sort),
          ),

          TextButton.icon(
            onPressed: () {},
            label: Text("Filter"),
            icon: Icon(Icons.filter_alt),
          ),
        ],
      ),

      Expanded(child: OrderList(allOrders: allOrders)),
    ],
  );
}
