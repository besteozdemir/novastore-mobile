// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/catalog_theme.dart';

class CatalogBanner extends StatelessWidget {
  const CatalogBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: ColoredBox(
        color: const Color(0xFFE1EADC),
        child: Stack(
          children: [
            Positioned.fill(
              child: FractionallySizedBox(
                alignment: Alignment.centerRight,
                widthFactor: .57,
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.transparent, Colors.white],
                    stops: [0, .32],
                  ).createShader(bounds),
                  child: Image.asset(
                    'assets/images/catalog-banner.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    excludeFromSemantics: true,
                  ),
                ),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 156),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: .56,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 22, 4, 22),
                  child: Text(
                    'Günlük hayat için seçili ürünler',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: catalogGreen,
                      fontWeight: FontWeight.w800,
                      height: 1.11,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
