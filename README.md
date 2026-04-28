# AI Roast Battle

Flutter tabanli, fotoğraf uzerinden AI destekli roast/battle icerigi ureten mobil uygulama.

## Teknoloji Yigini

- Flutter + Dart
- Firebase Core + Firebase Auth
- State management: `flutter_bloc`
- DI: `get_it`
- AI cagri katmani: Firebase Functions proxy + Gemini REST API

## Proje Yapisi

- `lib/cekirdek`: tema, sabitler, ortak servisler
- `lib/ozellikler/giris`: splash, onboarding, auth akisi
- `lib/ozellikler/roast`: roast/battle UI + cubit + veri modelleri + AI servisleri
- `test`: birim ve widget testleri

## Kurulum

1. Flutter surumunu kontrol et:
   - `flutter --version`
2. Bagimliliklari yukle:
   - `flutter pub get`
3. Firebase dosyalarinin projede oldugunu dogrula:
   - `android/app/google-services.json`
   - iOS icin ilgili `GoogleService-Info.plist`

## Kritik Guvenlik Notu

Gemini API key kodda tutulmaz. Uygulama sadece backend proxy uzerinden AI cagrisi yapar.

### 1) Backend (Firebase Functions) kurulumu

- `cd functions && npm install`
- Firebase env degiskenlerini tanimla:
  - `firebase functions:secrets:set GEMINI_API_KEY`
  - `firebase functions:secrets:set ALLOWED_ORIGINS`
  - `firebase functions:secrets:set RATE_LIMIT_PER_MINUTE`
- Deploy:
  - `firebase deploy --only functions`

### 2) Mobil uygulama ayari

Uygulamayi `ROAST_PROXY_BASE_URL` ile calistirmalisin:

- Gelistirme:
  - `flutter run --dart-define=ROAST_PROXY_BASE_URL=https://<region>-<project-id>.cloudfunctions.net`
- Build:
  - `flutter build apk --dart-define=ROAST_PROXY_BASE_URL=https://<region>-<project-id>.cloudfunctions.net`

`ROAST_PROXY_BASE_URL` verilmezse uygulama AI istegini baslatmaz ve acik hata mesaji dondurur.
Istemci tarafinda `GEMINI_API_KEY` tutulmaz.

## Gelistirme Komutlari

- Statik analiz:
  - `flutter analyze`
- Test:
  - `flutter test`
- Android debug build:
  - `flutter build apk --debug --dart-define=ROAST_PROXY_BASE_URL=https://<region>-<project-id>.cloudfunctions.net`

## CI

GitHub Actions pipeline dosyasi: `.github/workflows/flutter_ci.yml`

Her push/PR icin:
- `flutter pub get`
- `flutter analyze`
- `flutter test`
- Android debug build dogrulamasi

## Iyilestirme Backlog Onerisi

- Crash raporlama (Firebase Crashlytics / Sentry)
- Cubit katmani icin ek unit testler
