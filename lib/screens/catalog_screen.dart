// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_catalog.dart';
import '../theme/catalog_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/catalog_banner.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, this.productLoader = loadProducts});

  final Future<List<Product>> Function() productLoader;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _searchController = TextEditingController();
  late Future<List<Product>> _products;
  String? _category;

  @override
  void initState() {
    super.initState();
    _products = widget.productLoader();
    _searchController.addListener(_refreshSearch);
  }

  void _refreshSearch() => setState(() {});

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 18,
        actions: const [CartButton(), SizedBox(width: 8)],
        title: const Text(
          'NovaStore',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 22),
          children: [
            const CatalogBanner(),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Ürün ara',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: _searchController.clear,
                        tooltip: 'Aramayı temizle',
                        icon: const Icon(Icons.close_rounded),
                      ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Color(0xFFDFE6DC)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<Product>>(
              future: _products,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Padding(
                    padding: EdgeInsets.all(30),
                    child: Center(
                      child: Column(
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 12),
                          Text('Ürünler yükleniyor…'),
                        ],
                      ),
                    ),
                  );
                }
                if (snapshot.hasError) {
                  return Column(
                    children: [
                      const SizedBox(height: 20),
                      const Text('Ürünler yüklenemedi.'),
                      TextButton(
                        onPressed: () {
                          final products = widget.productLoader();
                          setState(() {
                            _products = products;
                          });
                        },
                        child: const Text('Tekrar dene'),
                      ),
                    ],
                  );
                }
                final products = snapshot.requireData;
                final categories = products
                    .map((item) => item.category)
                    .toSet();
                final visible = filterProducts(
                  products,
                  query: _searchController.text,
                  category: _category,
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _categoryChip(null),
                          for (final category in categories) ...[
                            const SizedBox(width: 8),
                            _categoryChip(category),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Ürünler',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                        Text(
                          '${visible.length} ürün',
                          style: const TextStyle(color: catalogGreen),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    if (visible.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 30),
                        child: Text(
                          'Aramanıza uygun ürün bulunamadı.',
                          textAlign: TextAlign.center,
                        ),
                      )
                    else
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final width = (constraints.maxWidth - 12) / 2;
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  mainAxisExtent: ProductCard.gridExtent(
                                    context,
                                    width,
                                    visible,
                                  ),
                                ),
                            itemCount: visible.length,
                            itemBuilder: (context, index) => ProductCard(
                              product: visible[index],
                              onTap: () => _openProduct(visible[index]),
                            ),
                          );
                        },
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openProduct(Product product) {
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: RouteSettings(arguments: product),
        builder: (_) => const ProductDetailScreen(),
      ),
    );
  }

  Widget _categoryChip(String? category) {
    final selected = _category == category;
    return ChoiceChip(
      label: Text(category ?? 'Tümü'),
      selected: selected,
      showCheckmark: false,
      selectedColor: const Color(0xFFDFEBDD),
      backgroundColor: Colors.white,
      side: BorderSide(
        color: selected ? const Color(0xFFB5CBB5) : const Color(0xFFDFE6DC),
      ),
      labelStyle: TextStyle(
        color: catalogGreen,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
      onSelected: (value) {
        setState(() => _category = value ? category : null);
      },
    );
  }
}
