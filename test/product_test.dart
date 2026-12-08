import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:novastore_mobile/models/product.dart';
import 'package:novastore_mobile/services/product_catalog.dart';

const sample = <String, dynamic>{
  'id': 14,
  'name': 'Örnek Ürün',
  'category': 'Kitap',
  'price': 75.5,
  'stock': 3,
  'description': 'Örnek açıklama.',
  'imagePath': 'assets/images/novel.jpg',
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Product preserves all JSON fields in a round trip', () {
    final product = Product.fromJson(sample);

    expect(product.id, 14);
    expect(product.name, 'Örnek Ürün');
    expect(product.category, 'Kitap');
    expect(product.price, 75.5);
    expect(product.stock, 3);
    expect(product.description, 'Örnek açıklama.');
    expect(product.imagePath, 'assets/images/novel.jpg');
    expect(product.toJson(), sample);
  });

  test('Product accepts whole-lira JSON prices', () {
    final product = Product.fromJson({...sample, 'price': 75});

    expect(product.price, 75.0);
    expect(product.price, isA<double>());
  });

  test(
    'Bundled JSON contains the 12 products and distinct local images',
    () async {
      final products = await loadProducts();

      expect(
        products.map(
          (product) =>
              (product.name, product.category, product.price, product.stock),
        ),
        [
          ('Kablosuz Klavye', 'Elektronik', 750, 15),
          ('Kablosuz Mouse', 'Elektronik', 350, 35),
          ('Bluetooth Kulaklık', 'Elektronik', 1200, 8),
          ('Tişört', 'Giyim', 300, 50),
          ('Sweatshirt', 'Giyim', 650, 12),
          ('Kot Pantolon', 'Giyim', 900, 25),
          ('Roman', 'Kitap', 180, 40),
          ('SQL Eğitim Kitabı', 'Kitap', 420, 18),
          ('Yüz Kremi', 'Kozmetik', 250, 22),
          ('Şampuan', 'Kozmetik', 150, 10),
          ('Seramik Kupa', 'Ev ve Yaşam', 120, 30),
          ('Masa Lambası', 'Ev ve Yaşam', 550, 6),
        ],
      );
      expect(products.map((product) => product.id).toSet(), hasLength(12));
      expect(
        products.map((product) => product.imagePath).toSet(),
        hasLength(12),
      );
      for (final product in products) {
        expect(product.description.trim(), isNotEmpty);
        final bytes = await rootBundle.load(product.imagePath);
        expect(bytes.lengthInBytes, greaterThan(0), reason: product.imagePath);
      }
      final banner = await rootBundle.load('assets/images/catalog-banner.jpg');
      expect(banner.lengthInBytes, greaterThan(0));
    },
  );

  test('Search folds Turkish letters and combines with category', () async {
    final products = await loadProducts();

    expect(
      filterProducts(
        products,
        query: '  TİSORT  ',
        category: 'Giyim',
      ).map((p) => p.name),
      ['Tişört'],
    );
    expect(
      filterProducts(
        products,
        query: '  yuz  ',
        category: 'Kozmetik',
      ).map((p) => p.name),
      ['Yüz Kremi'],
    );
    expect(
      filterProducts(products, query: 'kablosuz', category: 'Kitap'),
      isEmpty,
    );
    expect(
      filterProducts(products, query: '', category: 'Kitap'),
      hasLength(2),
    );
    expect(filterProducts(products, query: ''), hasLength(12));
  });
}
