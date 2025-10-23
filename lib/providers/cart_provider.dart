import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  
  List<CartItem> get items => _items;
  
  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get subtotal => _items.fold(0.0, 
    (sum, item) => sum + (item.product.price * item.quantity));
  
  double get shipping => 7.0; // o 15.0 si es express
  
  double get discount {
    if (subtotal >= 100.0) {
      return subtotal * 0.03;
    }
    return 0.0;
  }
  
  double get total => subtotal + shipping - discount;
  
  bool get isEmpty => _items.isEmpty;
  
  bool get hasDiscount => discount > 0;
  
  void addToCart(Product product, [int quantity = 1]) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex != -1) {
      _items[existingIndex] = CartItem(
        product: product,
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    
    notifyListeners();
  }
  
  void updateQuantity(String productId, int newQuantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    
    if (index != -1) {
      if (newQuantity <= 0) {
        removeItem(productId);
      } else {
        _items[index] = CartItem(
          product: _items[index].product,
          quantity: newQuantity,
        );
        notifyListeners();
      }
    }
  }
  
  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }
  
  void clear() {
    _items.clear();
    notifyListeners();
  }
  
  int getQuantity(String productId) {
    final item = _items.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItem(product: Product(
        id: '',
        name: '',
        price: 0,
        image: '',
        category: '',
        weight: '',
        pricePerUnit: '',
        description: '',
      ), quantity: 0),
    );
    return item.quantity;
  }
  
  bool isInCart(String productId) {
    return _items.any((item) => item.product.id == productId);
  }
}
