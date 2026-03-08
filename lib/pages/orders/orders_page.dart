import 'package:flutter/material.dart';

import '../../models/order_item.dart';
import '../../widgets/page_card.dart';
import 'order_details_page.dart';

class OrdersPage extends StatefulWidget {
  final List<OrderItem> orders;

  const OrdersPage({
    super.key,
    required this.orders,
  });

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  late List<OrderItem> ordersState;

  @override
  void initState() {
    super.initState();
    ordersState = List<OrderItem>.from(widget.orders);
  }

  Color _statusColor(String status) {
    if (status == 'Ολοκληρώθηκε') return const Color(0xFF22C55E);
    if (status == 'Σε εξέλιξη') return const Color(0xFF3B82F6);
    return const Color(0xFFFFB020);
  }

  void _updateOrder(OrderItem oldOrder, OrderItem updatedOrder) {
    final index = ordersState.indexOf(oldOrder);
    if (index != -1) {
      setState(() {
        ordersState[index] = updatedOrder;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageCard(
      title: 'Λίστα Παραγγελιών',
      child: ListView.separated(
        itemCount: ordersState.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final order = ordersState[index];
          final statusColor = _statusColor(order.status);

          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () async {
              final updatedOrder = await Navigator.push<OrderItem>(
                context,
                MaterialPageRoute(
                  builder: (_) => OrderDetailsPage(order: order),
                ),
              );

              if (updatedOrder != null) {
                _updateOrder(order, updatedOrder);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF10141D),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.04),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      order.orderId,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      order.customerName,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '€${order.total.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: statusColor),
                      ),
                      child: Text(
                        order.status,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      order.date,
                      textAlign: TextAlign.right,
                      style: const TextStyle(color: Colors.white54),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}