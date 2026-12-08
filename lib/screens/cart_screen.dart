// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../theme/catalog_theme.dart';
import '../utils/format_price.dart';
import '../widgets/cart_scope.dart';
import '../widgets/quantity_controls.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const _demoMessage = 'Bu bir demo siparişidir. Gerçek ödeme alınmaz.';

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Geri dön',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const FittedBox(fit: BoxFit.scaleDown, child: Text('Sepetim')),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            if (cart.items.isEmpty) ...[
              const SizedBox(height: 42),
              const Icon(
                Icons.shopping_bag_outlined,
                size: 52,
                color: catalogGreen,
              ),
              const SizedBox(height: 16),
              Text(
                'Sepetiniz boş.',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ] else ...[
              for (final item in cart.items.values)
                _CartProduct(item: item, cart: cart),
              const SizedBox(height: 8),
              Text('Toplam ${cart.itemCount} adet'),
              const SizedBox(height: 4),
              Text(
                'Toplam tutar: ${formatPrice(cart.total)}',
                style: textTheme.titleLarge?.copyWith(
                  color: catalogGreen,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              const Text(_demoMessage),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () => _placeDemoOrder(context),
                child: const Text(
                  'Siparişi tamamla',
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            const SizedBox(height: 8),
            TextButton(
              onPressed: () =>
                  Navigator.popUntil(context, (route) => route.isFirst),
              child: const Text(
                'Alışverişe devam et',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _placeDemoOrder(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Demo siparişi'),
        content: const Text(_demoMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Onayla'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    CartScope.of(context).clear();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Demo siparişi tamamlandı. Ödeme alınmadı.'),
          duration: Duration(seconds: 2),
        ),
      );
  }
}

class _CartProduct extends StatelessWidget {
  const _CartProduct({required this.item, required this.cart});

  final CartItem item;
  final CartScope cart;

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE5E9E1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    product.imagePath,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formatPrice(item.total),
                        style: textTheme.titleSmall?.copyWith(
                          color: catalogGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  QuantityControls(
                    quantity: item.quantity,
                    onDecrease: item.quantity > 1
                        ? () => cart.decrease(product)
                        : null,
                    onIncrease: cart.availableFor(product) > 0
                        ? () => cart.add(product, 1)
                        : null,
                  ),
                  TextButton(
                    onPressed: () => cart.remove(product),
                    child: const Text('Sepetten çıkar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
