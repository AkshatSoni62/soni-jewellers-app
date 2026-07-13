import 'package:jewellery_store/models/cart_item.dart';

class OrderModel {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final double totalWeight;
  final DateTime orderDate;

  OrderModel({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.totalWeight,
    required this.orderDate,
  });
}
