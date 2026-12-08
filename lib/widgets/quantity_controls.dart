// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class QuantityControls extends StatelessWidget {
  const QuantityControls({
    super.key,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
  });

  final int quantity;
  final VoidCallback? onDecrease;
  final VoidCallback? onIncrease;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        IconButton.outlined(
          onPressed: onDecrease,
          tooltip: 'Adedi azalt',
          icon: const Icon(Icons.remove_rounded),
        ),
        Text(
          '$quantity',
          semanticsLabel: 'Adet: $quantity',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        IconButton.outlined(
          onPressed: onIncrease,
          tooltip: 'Adedi artır',
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}
