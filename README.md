# NovaStore Mobile

Flutter ile geliştirilen çevrimdışı bir Android eğitim kataloğu.

## Özellikler

- Banner ve iki sütunlu ürün kataloğu
- Ürün arama ve kategori filtreleme
- Ürün detayı, stok bilgisi ve adet seçimi
- Bellekte tutulan sepet, toplam tutar ve ödeme içermeyen demo siparişi
- Yerel JSON verisi ve yerel görseller. [Görsel kaynakları](docs/gorsel-kaynaklari.md)

## Flutter sürümü

Flutter 3.50.2 ve Dart 3.14.2.

## Kurulum ve çalıştırma

1. JDK 21, Android SDK Platform 36, Build-Tools 36.0.0 ve Android NDK r30 (`30.0.16248370`) kurun. NDK sürümünü Android Studio SDK Manager'da **NDK (Side by side)** altında seçin. [Android NDK kurulum kılavuzu](https://developer.android.com/studio/projects/install-ndk)
2. API 36 emülatörünü açıp proje klasöründe şu komutları çalıştırın.

   ```powershell
   flutter doctor
   flutter pub get
   flutter devices
   flutter run -d emulator-5554
   ```

   Emülatör kimliği farklıysa `flutter devices` çıktısındaki kimliği kullanın.

Analiz, test ve APK derlemesi için şu komutları kullanın.

```powershell
flutter analyze
flutter test
flutter build apk --release
```

## Ekran görüntüleri

- [Katalog](docs/screenshots/katalog.png)
- [Kategori filtresi](docs/screenshots/kategori-filtresi.png)
- [Ürün arama](docs/screenshots/urun-arama.png)
- [Ürün detayı](docs/screenshots/urun-detayi.png)
- [Sepet](docs/screenshots/sepet.png)
- [Boş sepet](docs/screenshots/bos-sepet.png)
