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

## Lisans ve izin

Telif hakkı (c) 2027 Muhammed Okbi. Bu proje [PolyForm Noncommercial 1.0.0](LICENSE) lisansıyla paylaşılır.

- **Serbest:** kişisel, okul ve araştırma amaçlı, ticari olmayan kullanım.
- **İsim kalır:** paylaşılan her kopyada, değiştirilmiş olsa bile, lisans ve şu satır bulunmalıdır:
  `Required Notice: Copyright (c) 2027 Muhammed Okbi (https://github.com/Muhammedokbi)`
- **İzin gerekir:** para kazanmak için veya şirkette kullanmadan önce yazılı izin alınmalıdır. İletişim: [https://muhammedokbi.github.io/profile/](https://muhammedokbi.github.io/profile/)
- Başkalarına ait kütüphane, model, görsel ve yazı tipleri bu lisansa girmez, kendi lisanslarında kalır.

**English:** Free for noncommercial use if the license and the notice line above are kept. Commercial use needs prior written permission: [contact](https://muhammedokbi.github.io/profile/). Third-party parts keep their own licenses.
