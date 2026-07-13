import 'package:jewellery_store/models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  int get totalPrice => product.price * quantity;
  double get totalWeight => product.weight * quantity;
}
