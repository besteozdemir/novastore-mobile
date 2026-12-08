// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import 'cart_scope.dart';

class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = CartScope.of(context).itemCount;
    return IconButton(
      tooltip: count == 0 ? 'Sepeti aç' : 'Sepeti aç, $count adet',
      onPressed: () {
        FocusManager.instance.primaryFocus?.unfocus();
        Navigator.push<void>(
          context,
          MaterialPageRoute(builder: (_) => const CartScreen()),
        );
      },
      icon: ExcludeSemantics(
        child: Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          child: const Icon(Icons.shopping_bag_outlined),
        ),
      ),
    );
  }
}
