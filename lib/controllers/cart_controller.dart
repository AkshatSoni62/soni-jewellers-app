import 'package:flutter/material.dart';
import 'package:jewellery_store/models/cart_item.dart';
import 'package:jewellery_store/models/product.dart';

class CartController extends ChangeNotifier {
  // Private constructor for Singleton pattern
  CartController._internal();

  // The single shared instance of the controller
  static final CartController _instance = CartController._internal();

  // Factory constructor that returns the shared instance
  factory CartController() => _instance;

  // Internal mutable list of cart items
  final List<CartItem> _items = [];

  // Expose an unmodifiable view of items to prevent external modifications
  List<CartItem> get items => List.unmodifiable(_items);

  // Get total item count in the cart
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  // Get total cost of all items in the cart
  int get totalAmount => _items.fold(0, (sum, item) => sum + item.totalPrice);

  // Get total gold/silver weight in the cart
  double get totalWeight => _items.fold(0.0, (sum, item) => sum + item.totalWeight);

  // Adds an item to the cart, or increases the quantity if already present
  void addItem(Product product, {int quantity = 1}) {
    for (var item in _items) {
      if (item.product.id == product.id) {
        item.quantity += quantity;
        notifyListeners();
        return;
      }
    }
    _items.add(CartItem(product: product, quantity: quantity));
    notifyListeners();
  }

  // Decreases the quantity of an item, removing it entirely if quantity drops below 1
  void decreaseQuantity(Product product) {
    for (var item in _items) {
      if (item.product.id == product.id) {
        if (item.quantity > 1) {
          item.quantity--;
        } else {
          _items.remove(item);
        }
        notifyListeners();
        return;
      }
    }
  }

  // Removes a product entirely from the cart
  void removeItem(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  // Resets the cart to empty
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
