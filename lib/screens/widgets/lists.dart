import 'package:flutter/material.dart';
import 'package:lancer/screens/widgets/datacards.dart';
import 'package:lancer/models/order.dart';

class OrderListItem extends StatefulWidget {
  final Order singleOrder;

  const OrderListItem({super.key, required this.singleOrder});

  @override
  State<OrderListItem> createState() => OrderListItemState();
}

class OrderList extends StatefulWidget {
  final List<Order> allOrders;

  const OrderList({super.key, required this.allOrders});

  @override
  State<OrderList> createState() => OrderListState();
}

class OrderListItemState extends State<OrderListItem> {
  late Order singleOrder;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    singleOrder = widget.singleOrder;
  }

  @override
  Widget build(BuildContext context) => DatacardSuperSmallBigtext(
    heading: singleOrder.customerId,
    subheading: singleOrder.orderUuid,
    bigText: "\$${singleOrder.computeGrandTotal.toStringAsFixed(2)}",
  );
}

class OrderListState extends State<OrderList> {
  late List<Order> allOrders;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    allOrders = widget.allOrders;
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: .symmetric(horizontal: 15, vertical: 15),
    child: ListView.builder(
      itemCount: allOrders.length,
      itemBuilder: (context, index) =>
          OrderListItem(singleOrder: allOrders[index]),
    ),
  );
}
