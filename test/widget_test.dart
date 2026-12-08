import 'dart:async';

// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:novastore_mobile/models/product.dart';
import 'package:novastore_mobile/screens/catalog_screen.dart';
import 'package:novastore_mobile/services/product_catalog.dart';
import 'package:novastore_mobile/theme/catalog_theme.dart';
import 'package:novastore_mobile/widgets/cart_scope.dart';

void main() {
  late List<Product> products;

  setUpAll(() async {
    products = await loadProducts();
  });

  Future<void> openCatalog(
    WidgetTester tester,
    Future<List<Product>> Function() loader, {
    Size size = const Size(393, 851),
    TextScaler textScaler = TextScaler.noScaling,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      CartProvider(
        child: MaterialApp(
          theme: buildCatalogTheme(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: textScaler),
            child: child!,
          ),
          home: CatalogScreen(productLoader: loader),
        ),
      ),
    );
  }

  testWidgets('Search and selection work together, including empty results', (
    tester,
  ) async {
    await openCatalog(tester, () async => products);
    await tester.pumpAndSettle();

    expect(find.text('NovaStore'), findsOneWidget);
    expect(find.text('12 ürün'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Giyim'));
    await tester.pumpAndSettle();
    expect(find.text('3 ürün'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'kablosuz');
    await tester.pumpAndSettle();
    expect(find.text('Aramanıza uygun ürün bulunamadı.'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Elektronik'));
    await tester.pumpAndSettle();
    expect(find.text('2 ürün'), findsOneWidget);
    expect(find.text('Kablosuz Klavye'), findsOneWidget);
    expect(find.text('Kablosuz Mouse'), findsOneWidget);
    expect(find.text('Bluetooth Kulaklık'), findsNothing);

    await tester.tap(find.byTooltip('Aramayı temizle'));
    await tester.pumpAndSettle();
    expect(find.text('3 ürün'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Catalog reports a failed load and retries', (tester) async {
    final firstLoad = Completer<List<Product>>();
    var attempts = 0;
    await openCatalog(tester, () {
      attempts++;
      return attempts == 1 ? firstLoad.future : Future.value(products);
    });

    expect(find.text('Ürünler yükleniyor…'), findsOneWidget);
    firstLoad.completeError(const FormatException('Invalid test JSON'));
    await tester.pumpAndSettle();
    expect(find.text('Ürünler yüklenemedi.'), findsOneWidget);

    await tester.tap(find.text('Tekrar dene'));
    await tester.pumpAndSettle();
    expect(find.text('12 ürün'), findsOneWidget);
    expect(attempts, 2);
  });

  testWidgets('Two-column grid fits a narrow screen with enlarged text', (
    tester,
  ) async {
    await openCatalog(
      tester,
      () async => products,
      size: const Size(320, 640),
      textScaler: TextScaler.linear(1.5),
    );
    await tester.pumpAndSettle();

    final grid = tester.widget<GridView>(find.byType(GridView));
    final delegate =
        grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, 2);
    await tester.scrollUntilVisible(
      find.text('Masa Lambası'),
      270,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Masa Lambası'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
