import 'package:flutter/material.dart';
import 'package:jewellery_store/models/order.dart';
import 'package:jewellery_store/models/cart_item.dart';

class OrdersController extends ChangeNotifier {
  // Private constructor for Singleton pattern
  OrdersController._internal();

  // The single shared instance of the controller
  static final OrdersController _instance = OrdersController._internal();

  // Factory constructor that returns the shared instance
  factory OrdersController() => _instance;

  // Internal list of placed orders
  final List<OrderModel> _orders = [];

  // Expose an unmodifiable view of orders to prevent external modifications
  List<OrderModel> get orders => List.unmodifiable(_orders);

  // Places a new order, creating an OrderModel from current cart items, and clears the cart
  void placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required double totalWeight,
  }) {
    // Generate a simple unique order ID using the current timestamp
    final String orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch}';

    final newOrder = OrderModel(
      id: orderId,
      // Create a copy of the items list so the cart's subsequent clearing doesn't affect it
      items: List.from(items),
      totalAmount: totalAmount,
      totalWeight: totalWeight,
      orderDate: DateTime.now(),
    );

    // Insert at the beginning of the list so new orders appear on top
    _orders.insert(0, newOrder);
    notifyListeners();
  }
}
