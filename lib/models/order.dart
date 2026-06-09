import 'package:uuid/uuid.dart';

final uuid = Uuid();

// class for each subitem

class OrderItem {
  final String productCode;
  final double itemQuantity;
  double pricePerUnit;
  double itemTotal;

  double get computeItemTotal => (pricePerUnit * itemQuantity);

  OrderItem({
    required this.productCode,
    required this.itemQuantity,
    this.pricePerUnit = 0,
    this.itemTotal = 0,
  }) {
    itemTotal = computeItemTotal;
  }

  double get getItemTotal => itemTotal;
  // TODO: Methods for item total
}

class Order {
  final String orderUuid;
  final String customerId;
  List<OrderItem> orderItems;
  double grandTotal;

  double computeGrandTotal() {
    double total = 0;
    for (OrderItem orderItem in orderItems) {
      total += orderItem.getItemTotal;
    }
    return total;
  }

  Order({required this.customerId})
    : orderUuid = uuid.v4(),
      orderItems = [],
      grandTotal = 0 {
    grandTotal = computeGrandTotal();
  }

  void addOrderItem(OrderItem orderItem, [int priceCode = 0]) {
    orderItems.add(orderItem);
    
    // TODO: Search database for item, apply price code based on customer
  }
}
