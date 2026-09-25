# HearAssist

Flutter ile gelistirilen, isitsel destek uygulamasinin Faz 1 arayuz prototipidir.

Bu fazda mikrofon ve gercek ses isleme yoktur. Ana ekrandaki `BASLAT` dugmesi, UI akisini test etmek icin demo ses seviyelerini simule eder.

## Kurulum

Flutter SDK kurulduktan sonra proje klasorunde:

```powershell
flutter create --platforms=android .
flutter pub get
flutter analyze
flutter run
```