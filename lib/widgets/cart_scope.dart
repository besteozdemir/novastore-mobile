// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends StatefulWidget {
  const CartProvider({super.key, required this.child});

  final Widget child;

  @override
  State<CartProvider> createState() => _CartProviderState();
}

class _CartProviderState extends State<CartProvider> {
  final Map<int, CartItem> _items = {};

  bool _add(Product product, int quantity) {
    final item = _items[product.id];
    final storedProduct = item?.product ?? product;
    final newQuantity = (item?.quantity ?? 0) + quantity;
    if (quantity < 1 || newQuantity > storedProduct.stock) return false;

    setState(() {
      _items[product.id] = CartItem(
        product: storedProduct,
        quantity: newQuantity,
      );
    });
    return true;
  }

  void _decrease(Product product) {
    final item = _items[product.id];
    if (item == null || item.quantity <= 1) return;

    setState(() {
      _items[product.id] = CartItem(
        product: item.product,
        quantity: item.quantity - 1,
      );
    });
  }

  void _remove(Product product) {
    setState(() => _items.remove(product.id));
  }

  void _clear() {
    setState(_items.clear);
  }

  @override
  Widget build(BuildContext context) {
    return CartScope(
      items: Map.unmodifiable(_items),
      add: _add,
      decrease: _decrease,
      remove: _remove,
      clear: _clear,
      child: widget.child,
    );
  }
}

class CartScope extends InheritedWidget {
  const CartScope({
    super.key,
    required this.items,
    required this.add,
    required this.decrease,
    required this.remove,
    required this.clear,
    required super.child,
  });

  final Map<int, CartItem> items;
  final bool Function(Product, int) add;
  final void Function(Product) decrease;
  final void Function(Product) remove;
  final VoidCallback clear;

  static CartScope of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CartScope>()!;
  }

  int get itemCount =>
      items.values.fold(0, (count, item) => count + item.quantity);
  double get total => items.values.fold(0.0, (sum, item) => sum + item.total);

  int availableFor(Product product) {
    final item = items[product.id];
    final remaining =
        (item?.product.stock ?? product.stock) - (item?.quantity ?? 0);
    return remaining < 0 ? 0 : remaining;
  }

  @override
  bool updateShouldNotify(CartScope oldWidget) => items != oldWidget.items;
}
