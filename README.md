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

Telif hakkı (c) 2027 Muhammed Okbi. Bu proje [Muhammed Okbi Lisansı 1.0](LICENSE) ile paylaşılır.

- **Kişisel kullanım:** ticari olmayan, kendi başına kullanım serbesttir.
- **Okul, üniversite, araştırma ve kurumlar:** ya Muhammed Okbi adı görünür biçimde yazılır ya da önceden yazılı izin alınır.
- **Paylaşma:** değiştirilmiş olsa bile her kopyada lisans ve şu satır kalır:
  `Copyright (c) 2027 Muhammed Okbi (https://github.com/Muhammedokbi)`
- **Ticari kullanım:** para kazanmak için veya şirkette kullanmadan önce yazılı izin şarttır.
- **İzin için iletişim:** [https://muhammedokbi.github.io/profile/](https://muhammedokbi.github.io/profile/)
- Başkalarına ait kütüphane, model, görsel ve yazı tipleri bu lisansa girmez, kendi lisanslarında kalır.

**English:** Personal noncommercial use is free. Schools, universities, researchers and institutions must either visibly credit Muhammed Okbi or get prior written permission. Shared copies must keep the license and the copyright line above. Commercial use needs prior written permission: [contact](https://muhammedokbi.github.io/profile/). Third-party parts keep their own licenses.
