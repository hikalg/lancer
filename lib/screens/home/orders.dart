import 'package:flutter/material.dart';
import 'package:fieldflow/models/order.dart';
import 'package:fieldflow/screens/widgets/lists.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => OrdersViewState();
}

class ActiveOrdersView extends StatefulWidget {
  final List<Order> ordersList;

  const ActiveOrdersView({super.key, required this.ordersList});

  @override
  State<ActiveOrdersView> createState() => ActiveOrdersViewState();
}

class OrdersViewState extends State<OrdersView> {

  var activeOrders = [Order(customerId: "1000")];
  
    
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
            Tab(text: "Active", icon: Icon(Icons.arrow_upward_rounded)),
            Tab(text: "Upcoming", icon: Icon(Icons.upcoming)),
            Tab(text: "Completed", icon: Icon(Icons.check)),
          ],
        ),
      ),
      body: TabBarView(
        children: [
          ActiveOrdersView(ordersList: activeOrders),
          ActiveOrdersView(ordersList: []),
          ActiveOrdersView(ordersList: []),
        ],
      ),
      floatingActionButton: Padding(
        padding: .symmetric(horizontal: 10, vertical: 10),
        child: Wrap(
          alignment: .spaceEvenly,

          children: [
            Padding(
              padding: .symmetric(horizontal: 10),
              child: FloatingActionButton.extended(
                backgroundColor: Color.fromARGB(255, 103, 80, 164),
                onPressed: () {},
                label: Text("Add", style: TextStyle(color: Colors.white),),
                icon: Icon(Icons.add, color: Colors.white,),
                heroTag: "addOrder",
              ),
            ),
            Padding(
              padding: .symmetric(horizontal: 10),
              child: FloatingActionButton.extended(
                onPressed: () {},
                label: Text("Search"),
                icon: Icon(Icons.search),
                heroTag: "searchOrder",
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: .centerFloat,
    ),
  );
}

class ActiveOrdersViewState extends State<ActiveOrdersView> {
  late List<Order> ordersList;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ordersList = widget.ordersList;
  }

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

          TextButton.icon(
            label: Text("Search"),
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),

      Expanded(child: OrderList(allOrders: ordersList)),
    ],
  );
}
