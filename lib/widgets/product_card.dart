// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/catalog_theme.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  static const _detailsPadding = EdgeInsets.fromLTRB(11, 8, 11, 10);
  static const _categoryGap = 3.0;
  static const _priceGap = 6.0;
  static const _categoryStyle = TextStyle(
    color: Color(0xFF53675A),
    fontSize: 11,
    fontWeight: FontWeight.w600,
  );
  static const _nameStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const _priceStyle = TextStyle(
    color: catalogGreen,
    fontSize: 16,
    fontWeight: FontWeight.w800,
  );

  final Product product;

  static double gridExtent(
    BuildContext context,
    double width,
    Iterable<Product> products,
  ) {
    final baseStyle = Theme.of(context).textTheme.bodyMedium!;
    final painter = TextPainter(
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    final detailsWidth = width - _detailsPadding.horizontal;

    double heightOf(String value, TextStyle style) {
      painter.text = TextSpan(text: value, style: baseStyle.merge(style));
      painter.layout(maxWidth: detailsWidth);
      return painter.height;
    }

    var maxTextHeight = 0.0;
    for (final product in products) {
      final textHeight =
          heightOf(product.category, _categoryStyle) +
          heightOf(product.name, _nameStyle) +
          heightOf(_formatPrice(product.price), _priceStyle);
      if (textHeight > maxTextHeight) maxTextHeight = textHeight;
    }
    painter.dispose();

    return width +
        maxTextHeight.ceilToDouble() +
        _detailsPadding.vertical +
        _categoryGap +
        _priceGap +
        2;
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = Theme.of(context).textTheme.bodyMedium!;
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE5E9E1)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Image.asset(
              product.imagePath,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          ),
          Expanded(
            child: Padding(
              padding: _detailsPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.category,
                    style: baseStyle.merge(_categoryStyle),
                  ),
                  const SizedBox(height: _categoryGap),
                  Text(product.name, style: baseStyle.merge(_nameStyle)),
                  const Spacer(),
                  const SizedBox(height: _priceGap),
                  Text(
                    _formatPrice(product.price),
                    style: baseStyle.merge(_priceStyle),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatPrice(double price) {
  final parts = price.toStringAsFixed(2).split('.');
  final lira = parts.first.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  final fraction = parts.last == '00' ? '' : ',${parts.last}';
  return '$lira$fraction TL';
}
