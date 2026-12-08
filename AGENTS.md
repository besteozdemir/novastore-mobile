# NovaStore Mobile

- Bu proje Android hedefli bir Flutter eğitim uygulamasıdır. Flutter 3.50.2, Dart 3.14.2, Java 21 ve Android SDK 36 kullanılır.
- Uygulamada yalnızca Flutter ve Dart SDK olanaklarını kullan. Ek üçüncü taraf paket, backend, veri tabanı veya gerçek ödeme entegrasyonu ekleme.
- Modelleri `lib/models`, ekranları `lib/screens`, ortak widget'ları `lib/widgets`, servisleri `lib/services` ve temayı `lib/theme` altında tut.
- Ürün görselleri için `assets/images`, yerel JSON için `assets/data`, testler için `test` dizinini kullan.
- Değişiklikleri `flutter analyze` ve `flutter test` ile doğrula. Android cihaz doğrulaması için `flutter run -d emulator-5554` komutunu kullan.
- Kullanıcı açıkça istemedikçe commit, push veya merge yapma. ShiftCare ve NovaStore SQL projeleri kapsam dışındadır.
