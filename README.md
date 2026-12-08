# NovaStore Mobile

Android için Flutter eğitim projesi. İlk aşamada Flutter sayaç uygulaması, Android derleme altyapısını doğrulamak için kullanılır.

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
