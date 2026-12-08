// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'screens/catalog_screen.dart';
import 'theme/catalog_theme.dart';
import 'widgets/cart_scope.dart';

void main() => runApp(const NovaStoreApp());

class NovaStoreApp extends StatelessWidget {
  const NovaStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CartProvider(
      child: MaterialApp(
        title: 'NovaStore',
        debugShowCheckedModeBanner: false,
        theme: buildCatalogTheme(),
        home: const CatalogScreen(),
      ),
    );
  }
}
