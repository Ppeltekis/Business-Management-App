class OrderLineItem {
  final String productCode;
  final String productName;
  final int quantity;
  final double unitPrice;

  OrderLineItem({
    required this.productCode,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
  });

  double get total => quantity * unitPrice;
}

class OrderItem {
  final String orderId;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String customerAddress;
  final double total;
  final String status;
  final String date;
  final List<OrderLineItem> items;

  OrderItem({
    required this.orderId,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.customerAddress,
    required this.total,
    required this.status,
    required this.date,
    required this.items,
  });

  OrderItem copyWith({
    String? orderId,
    String? customerName,
    String? customerEmail,
    String? customerPhone,
    String? customerAddress,
    double? total,
    String? status,
    String? date,
    List<OrderLineItem>? items,
  }) {
    return OrderItem(
      orderId: orderId ?? this.orderId,
      customerName: customerName ?? this.customerName,
      customerEmail: customerEmail ?? this.customerEmail,
      customerPhone: customerPhone ?? this.customerPhone,
      customerAddress: customerAddress ?? this.customerAddress,
      total: total ?? this.total,
      status: status ?? this.status,
      date: date ?? this.date,
      items: items ?? this.items,
    );
  }
}