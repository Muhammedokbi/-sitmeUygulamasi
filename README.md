# HearAssist

HearAssist, Flutter ile geliştirilen işitsel destek uygulamasının Faz 1 arayüz prototipidir. Büyük metinler, yüksek kontrast, ana ekran, kişisel seviye seçimi ve ayarlar ekranı içerir.

Bu aşamada mikrofon izni, canlı ses ölçümü, ses çıkışı veya ayarları cihaza kaydetme bulunmaz. Ana ekrandaki düğme yalnızca örnek gösterimi açıp kapatır. Ekrandaki değerler gerçek ölçüm değildir ve tıbbi amaç taşımaz.

## Gereksinimler

- Flutter SDK (Dart 3.3 veya üzeri)
- Android Studio ya da bağlı bir Android cihaz/emülatör

## Kurulum ve çalıştırma

Proje klasöründe:

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

Android klasörü proje içinde hazırdır. İlk Android çalıştırmasında Flutter gerekli Gradle bileşenlerini indirebilir.

## Proje yapısı

```text
lib/
├── main.dart
├── app/
│   ├── app.dart
│   └── theme.dart
└── screens/
    ├── home_screen.dart
    ├── calibration_screen.dart
    └── settings_screen.dart
android/
```

Ekran ve tema altyapısı Faz 1 kapsamındadır. Mikrofon izinleri, analiz, gain algoritması ve kalıcı ayarlar sonraki fazlarda servis/model katmanlarına ayrılacaktır.
