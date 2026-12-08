// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/catalog_theme.dart';
import '../utils/format_price.dart';
import '../widgets/cart_button.dart';
import '../widgets/cart_scope.dart';
import '../widgets/quantity_controls.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final argument = ModalRoute.of(context)?.settings.arguments;
    final cart = CartScope.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Geri dön',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Ürün detayı'),
        ),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: SafeArea(
        top: false,
        child: argument is Product
            ? _buildDetails(context, argument, cart)
            : const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Ürün bilgisi bulunamadı.',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildDetails(BuildContext context, Product product, CartScope cart) {
    final textTheme = Theme.of(context).textTheme;
    final available = cart.availableFor(product);
    final quantity = _quantity.clamp(0, available);
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 24),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset(product.imagePath, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          product.category,
          style: textTheme.labelLarge?.copyWith(color: catalogGreen),
        ),
        const SizedBox(height: 4),
        Text(
          product.name,
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          formatPrice(product.price),
          style: textTheme.titleLarge?.copyWith(
            color: catalogGreen,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 16),
        Text(product.description, style: textTheme.bodyLarge),
        const SizedBox(height: 12),
        Text('Stok: ${product.stock} adet', style: textTheme.titleSmall),
        const SizedBox(height: 10),
        Wrap(
          spacing: 14,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text('Adet'),
            QuantityControls(
              quantity: quantity,
              onDecrease: quantity > 1
                  ? () => setState(() => _quantity = quantity - 1)
                  : null,
              onIncrease: quantity < available
                  ? () => setState(() => _quantity = quantity + 1)
                  : null,
            ),
          ],
        ),
        if (available == 0)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              product.stock == 0
                  ? 'Stokta yok.'
                  : 'Sepette stok sınırına ulaşıldı.',
            ),
          ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: available == 0
              ? null
              : () {
                  if (!cart.add(product, quantity)) return;
                  setState(() => _quantity = 1);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text('$quantity adet sepete eklendi.'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                },
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          child: const Text('Sepete ekle', textAlign: TextAlign.center),
        ),
      ],
    );
  }
}
