# NovaStore Mobile

Android için Flutter eğitim kataloğu. Ürünler ve görseller uygulama paketinden yüklenir. Arama ve kategori filtreleri çevrimdışı çalışır.

## Geliştirme ortamı

- Flutter 3.50.2 ve Dart 3.14.2
- JDK 21
- Android SDK 36 ve Android NDK r30 (`30.0.16248370`)
- Android 16 (API 36) emülatörü

Emülatör açıkken proje kökünde çalıştırın.

```powershell
flutter pub get
flutter devices
flutter run -d emulator-5554
flutter analyze
flutter test
```

Emülatör kimliği farklıysa `flutter devices` çıktısındaki kimliği kullanın.

## Görseller

`assets/images/` altındaki 12 ürün görseli ve banner, NovaStore Mobile için yerleşik OpenAI ImageGen aracıyla üretildi ve uygulama paketine yerel JPEG olarak eklenir.

<details>
<summary>Görsel üretim istemleri</summary>

- `keyboard.jpg` — Premium minimalist e-commerce studio product photograph of charcoal compact wireless computer keyboard, three-quarter top view. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `mouse.jpg` — Premium minimalist e-commerce studio product photograph of warm off-white ergonomic wireless computer mouse, three-quarter top view. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `headphones.jpg` — Premium minimalist e-commerce studio product photograph of dark graphite Bluetooth over-ear headphones with padded headband upright. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `tshirt.jpg` — Premium minimalist e-commerce studio product photograph of plain cream cotton t-shirt laid flat, slightly styled short sleeves. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `sweatshirt.jpg` — Premium minimalist e-commerce studio product photograph of plain muted forest-green crewneck fleece sweatshirt laid flat. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `jeans.jpg` — Premium minimalist e-commerce studio product photograph of one pair classic blue denim jeans folded diagonally, visible pocket and seam detail. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `novel.jpg` — Premium minimalist e-commerce studio product photograph of one closed terracotta clothbound hardcover novel with minimal abstract sun artwork, no writing. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `sql-book.jpg` — Premium minimalist e-commerce studio product photograph of one upright deep green technical book with simple geometric database cylinder graphic, no writing. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `face-cream.jpg` — Premium minimalist e-commerce studio product photograph of one ivory face cream jar with sage lid, subtle embossed ornament, no writing. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `shampoo.jpg` — Premium minimalist e-commerce studio product photograph of one tall amber shampoo bottle with charcoal cap and blank ecru label. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `mug.jpg` — Premium minimalist e-commerce studio product photograph of one ivory speckled ceramic coffee mug with rounded handle. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `lamp.jpg` — Premium minimalist e-commerce studio product photograph of one compact olive green mushroom desk lamp with curved shade and round base. Single centered item on seamless light warm stone background (#eeeee8), fills middle 65 percent with generous margin on all edges. Square frame, subdued Nordic design, soft window light from top left, realistic materials and natural contact shadow. No branding, readable text, watermark, people or props.
- `catalog-banner.jpg` — Landscape editorial product still life for a modern catalog. Seamless pale sage green background (#e1eadc) across the frame. On the right two-thirds arrange a cream speckled mug in front, a deep green clothbound book underneath, and dark graphite headphones upright behind, a restrained olive pedestal. Objects subtley layered with soft sunlight and shadows, crisp realistic textures and forest green / warm cream palette. Quiet empty left quarter. No text, logo, people, or watermark.

</details>
