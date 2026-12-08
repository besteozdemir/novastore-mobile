// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:novastore_mobile/models/product.dart';
import 'package:novastore_mobile/screens/cart_screen.dart';
import 'package:novastore_mobile/screens/catalog_screen.dart';
import 'package:novastore_mobile/screens/product_detail_screen.dart';
import 'package:novastore_mobile/theme/catalog_theme.dart';
import 'package:novastore_mobile/widgets/cart_button.dart';
import 'package:novastore_mobile/widgets/cart_scope.dart';
import 'package:novastore_mobile/widgets/product_card.dart';

const keyboard = Product(
  id: 1,
  name: 'Kablosuz Klavye',
  category: 'Elektronik',
  price: 750,
  stock: 2,
  description: 'Sessiz tuşlu kompakt kablosuz klavye.',
  imagePath: 'assets/images/keyboard.jpg',
);

const mouse = Product(
  id: 2,
  name: 'Kablosuz Mouse',
  category: 'Elektronik',
  price: 350.5,
  stock: 3,
  description: 'Ergonomik kablosuz fare.',
  imagePath: 'assets/images/mouse.jpg',
);

const outOfStock = Product(
  id: 3,
  name: 'Masa Lambası',
  category: 'Ev ve Yaşam',
  price: 550,
  stock: 0,
  description: 'Sade tasarımlı masa lambası.',
  imagePath: 'assets/images/lamp.jpg',
);

void main() {
  Future<void> openCatalog(
    WidgetTester tester, {
    GlobalKey<NavigatorState>? navigatorKey,
    Size size = const Size(393, 851),
    double scale = 1,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      CartProvider(
        child: MaterialApp(
          navigatorKey: navigatorKey,
          theme: buildCatalogTheme(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: CatalogScreen(
            productLoader: () async => [keyboard, mouse, outOfStock],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pump();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder tooltip(String label) => find.byTooltip(label);
  Finder iconButton(String label) => find.byWidgetPredicate(
    (widget) => widget is IconButton && widget.tooltip == label,
  );
  Finder addButton() => find.widgetWithText(FilledButton, 'Sepete ekle');
  Finder productCard(String name) => find.widgetWithText(ProductCard, name);

  testWidgets(
    'Catalog passes Product through a MaterialPageRoute and preserves search on back',
    (tester) async {
      await openCatalog(tester);
      await tester.tap(find.widgetWithText(ChoiceChip, 'Elektronik'));
      await tester.enterText(find.byType(TextField), 'klavye');
      await tester.pumpAndSettle();
      await tapVisible(tester, productCard(keyboard.name));

      final detail = find.byType(ProductDetailScreen);
      final route = ModalRoute.of(tester.element(detail))!;
      expect(route, isA<MaterialPageRoute<void>>());
      expect(route.settings.arguments, same(keyboard));
      expect(find.text(keyboard.name), findsOneWidget);
      expect(find.text('Elektronik'), findsOneWidget);
      expect(find.text('750 TL'), findsOneWidget);
      expect(find.text(keyboard.description), findsOneWidget);
      expect(find.text('Stok: 2 adet'), findsOneWidget);
      final image = tester.widget<Image>(find.byType(Image));
      expect((image.image as AssetImage).assetName, keyboard.imagePath);

      await tapVisible(tester, tooltip('Geri dön'));
      expect(find.text('1 ürün'), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'klavye',
      );
      expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Elektronik'))
            .selected,
        isTrue,
      );
      expect(find.text(mouse.name), findsNothing);
    },
  );

  testWidgets('Missing and invalid route arguments show a safe fallback', (
    tester,
  ) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await openCatalog(tester, navigatorKey: navigatorKey);

    for (final argument in [null, 'invalid']) {
      navigatorKey.currentState!.push<void>(
        MaterialPageRoute(
          settings: RouteSettings(arguments: argument),
          builder: (_) => const ProductDetailScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Ürün bilgisi bulunamadı.'), findsOneWidget);
      expect(addButton(), findsNothing);
      await tapVisible(tester, tooltip('Geri dön'));
      expect(find.text('NovaStore'), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Repeated adds merge, update the badge, and enforce stock in both routes',
    (tester) async {
      await openCatalog(tester);
      await tapVisible(tester, productCard(keyboard.name));
      await tapVisible(tester, addButton());
      expect(find.text('1 adet sepete eklendi.'), findsOneWidget);
      expect(
        tester.widget<IconButton>(iconButton('Adedi artır')).onPressed,
        isNull,
      );

      await tapVisible(tester, addButton());
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Sepette stok sınırına ulaşıldı.'), findsOneWidget);
      expect(tester.widget<FilledButton>(addButton()).onPressed, isNull);
      final badge = tester.widget<Badge>(find.byType(Badge));
      expect((badge.label as Text).data, '2');
      expect(tooltip('Sepeti aç, 2 adet'), findsOneWidget);

      await tapVisible(tester, find.byType(CartButton));
      expect(find.byType(CartScreen), findsOneWidget);
      expect(find.text(keyboard.name), findsOneWidget);
      expect(find.text('Toplam 2 adet'), findsOneWidget);
      expect(find.text('Toplam tutar: 1.500 TL'), findsOneWidget);
      expect(
        tester.widget<IconButton>(iconButton('Adedi artır')).onPressed,
        isNull,
      );

      await tapVisible(tester, tooltip('Adedi azalt'));
      expect(find.text('Toplam tutar: 750 TL'), findsOneWidget);
      expect(
        tester.widget<IconButton>(iconButton('Adedi azalt')).onPressed,
        isNull,
      );
      await tapVisible(tester, tooltip('Adedi artır'));
      expect(find.text('Toplam tutar: 1.500 TL'), findsOneWidget);

      await tapVisible(tester, find.text('Sepetten çıkar'));
      expect(find.text('Sepetiniz boş.'), findsOneWidget);
      await tapVisible(tester, tooltip('Geri dön'));
      expect(find.byType(ProductDetailScreen), findsOneWidget);
      expect(tester.widget<FilledButton>(addButton()).onPressed, isNotNull);
      expect(tester.widget<Badge>(find.byType(Badge)).isLabelVisible, isFalse);
    },
  );

  testWidgets(
    'Selected quantities and several products contribute to the total',
    (tester) async {
      await openCatalog(tester);
      await tapVisible(tester, productCard(keyboard.name));
      await tapVisible(tester, tooltip('Adedi artır'));
      await tapVisible(tester, addButton());
      expect(find.text('2 adet sepete eklendi.'), findsOneWidget);
      await tapVisible(tester, tooltip('Geri dön'));

      await tapVisible(tester, productCard(mouse.name));
      await tapVisible(tester, addButton());
      await tapVisible(tester, tooltip('Geri dön'));
      final badge = tester.widget<Badge>(find.byType(Badge));
      expect((badge.label as Text).data, '3');
      await tapVisible(tester, find.byType(CartButton));

      expect(find.text(keyboard.name), findsOneWidget);
      expect(find.text(mouse.name), findsOneWidget);
      expect(find.text('Toplam 3 adet'), findsOneWidget);
      expect(find.text('Toplam tutar: 1.850,50 TL'), findsOneWidget);
    },
  );

  testWidgets(
    'Empty cart, demo cancellation and confirmation, and continue shopping',
    (tester) async {
      await openCatalog(tester);
      await tapVisible(tester, find.byType(CartButton));
      expect(find.text('Sepetiniz boş.'), findsOneWidget);
      expect(find.text('Siparişi tamamla'), findsNothing);
      await tapVisible(tester, find.text('Alışverişe devam et'));
      expect(find.text('NovaStore'), findsOneWidget);

      await tapVisible(tester, productCard(mouse.name));
      await tapVisible(tester, addButton());
      await tapVisible(tester, find.byType(CartButton));

      final checkout = find.text('Siparişi tamamla');
      await tapVisible(tester, checkout);
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(
        find.textContaining('Gerçek ödeme alınmaz.'),
        findsAtLeastNWidgets(1),
      );
      await tapVisible(tester, find.text('Vazgeç'));
      expect(find.text(mouse.name), findsOneWidget);
      await tapVisible(tester, checkout);
      await tapVisible(tester, find.text('Onayla'));
      expect(find.text('Sepetiniz boş.'), findsOneWidget);
      expect(
        find.text('Demo siparişi tamamlandı. Ödeme alınmadı.'),
        findsOneWidget,
      );

      await tapVisible(tester, find.text('Alışverişe devam et'));
      expect(find.text('NovaStore'), findsOneWidget);
      expect(tester.widget<Badge>(find.byType(Badge)).isLabelVisible, isFalse);
    },
  );

  testWidgets(
    'Out of stock has no enabled add and narrow routes fit enlarged text',
    (tester) async {
      final navigatorKey = GlobalKey<NavigatorState>();
      await openCatalog(
        tester,
        navigatorKey: navigatorKey,
        size: const Size(320, 640),
        scale: 2,
      );

      Future<void> openDetail(Product product) async {
        navigatorKey.currentState!.push<void>(
          MaterialPageRoute(
            settings: RouteSettings(arguments: product),
            builder: (_) => const ProductDetailScreen(),
          ),
        );
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(addButton(), 230);
      }

      await openDetail(outOfStock);
      expect(find.text('Stokta yok.'), findsOneWidget);
      expect(tester.widget<FilledButton>(addButton()).onPressed, isNull);
      expect(tester.takeException(), isNull);

      await tapVisible(tester, tooltip('Geri dön'));
      await openDetail(keyboard);
      await tapVisible(tester, addButton());
      await tapVisible(tester, find.byType(CartButton));
      await tester.scrollUntilVisible(find.text('Siparişi tamamla'), 200);
      expect(find.text('Toplam tutar: 750 TL'), findsOneWidget);
      await tapVisible(tester, find.text('Siparişi tamamla'));
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
