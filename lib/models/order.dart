import 'package:fieldflow/misc.dart';

// final uuid = Uuid();

// class for each subitem

class OrderItem {
  final String productCode;
  final double itemQuantity;
  final double pricePerUnit;

  double get itemTotal => (pricePerUnit * itemQuantity);

  OrderItem({
    required this.productCode,
    required this.itemQuantity,
    required this.pricePerUnit,
  });
  // TODO: Methods for item total
}

class Order {
  final String orderUuid;
  final String customerId;
  List<OrderItem> orderItems;

  double get computeGrandTotal {
    double total = 0;
    for (OrderItem orderItem in orderItems) {
      total += orderItem.itemTotal;
    }
    return total;
  }

  Order({required this.customerId}) : orderUuid = getRandomString(10), orderItems = [];

  Order.withItems({required this.customerId, required this.orderItems})
    : orderUuid = getRandomString(10);

  void addOrderItem(OrderItem orderItem, [int priceCode = 0]) {
    orderItems.add(orderItem);

    // TODO: Search database for item, apply price code based on customer
  }

  void addOrderItemManual(
    String productCode,
    double itemQuantity,
    double pricePerUnit,
  ) {
    orderItems.add(
      OrderItem(
        productCode: productCode,
        itemQuantity: itemQuantity,
        pricePerUnit: pricePerUnit,
      ),
    );
  }
}
