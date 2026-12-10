
> **"Gerçekler Can Yakar! 🎤"**

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/firebase-%23039BE5.svg?style=for-the-badge&logo=firebase)](https://firebase.google.com/)
[![Gemini AI](https://img.shields.io/badge/Gemini%20AI-8E75B2?style=for-the-badge&logo=google-gemini&logoColor=white)](https://deepmind.google/technologies/gemini/)

**Kapak Olsun**, fotoğraflarınızı analiz eden ve seçtiğiniz popüler karakterlerin ağzından size (veya arkadaşlarınıza) acımasız, komik ve zekice "roast"lar (iğnelemeler) yapan yapay zeka destekli bir mobil uygulamadır.

---

## ✨ Özellikler

- 🤖 **Yapay Zeka Destekli Analiz:** Google Gemini AI kullanarak fotoğraflardaki detayları yakalar.
- 🎭 **Karakter Çeşitliliği:** Fatih Terim'den Hacer Teyze'ye, İlber Ortaylı'dan Z Kuşağına kadar 20'den fazla ikonik karakter.
- 🔥 **Roast Modları:** "Tatlı Sert"ten "Acımasız"a kadar farklı dozlarda eleştiri seviyeleri.
- ⚔️ **Battle (Savaş) Modu:** İki fotoğrafı karşılaştırın ve yapay zekanın kazananı belirlemesini izleyin.
- 📱 **Premium UI/UX:** Glassmorphism tasarımı, akıcı animasyonlar (Lottie & Flutter Animate).
- 📤 **Hızlı Paylaşım:** Oluşturulan roastları anında ekran görüntüsü olarak paylaşın.

---

## 🎭 İkonik Karakterler

Uygulama, Türk pop kültürünün ve dünya edebiyatının en vurucu isimlerini barındırır:

| Karakter | Üslup |
| :--- | :--- |
| **Fatih Terim** | "What can I do sometimes?" - Otoriter ve teknik. |
| **İlber Ortaylı** | "Cahil kalmışsın evladım." - Entelektüel ve küçümseyici. |
| **Müge Anlı** | "Nerde o katil?" - Şüpheci ve sorgulayıcı. |
| **Hacer Teyze** | "Terliği yemeye hazır mısın?" - Anadolu usulü fırça. |
| **Z Kuşağı** | "L Bozo, çok cringe..." - Sarkastik ve modern. |
| **Gordon Ramsay** | "REAZALET!" - Mutfak disipliniyle yerin dibine sokan. |
| *Ve çok daha fazlası...* | Behzat Ç, Burhan Altıntop, Ramiz Dayı, Yıldız Tilbe... |

---

## 🚀 Teknoloji Yığını

- **Frontend:** [Flutter](https://flutter.dev) (Dart)
- **State Management:** `flutter_bloc` (Cubit)
- **Backend:** Firebase (Auth, Firestore, Storage, Functions, Cloud Messaging)
- **AI Engine:** Google Gemini AI (via Secure Firebase Functions Proxy)
- **Local DB:** Hive
- **Tasarım:** Glassmorphism, Google Fonts, Lottie, Shimmer, Confetti.

---

## 🛠️ Kurulum ve Çalıştırma

### Gereksinimler
- Flutter SDK (v3.7.0+)
- Firebase CLI
- Node.js (Backend proxy için)

### Adımlar

1. **Depoyu Klonlayın:**
   ```bash
   git clone https://github.com/EnesKaraca44/AI-Roast-Battle.git
   cd AI-Roast-Battle
   ```

2. **Bağımlılıkları Yükleyin:**
   ```bash
   flutter pub get
   ```

3. **Backend Proxy (Firebase Functions) Ayarı:**
   Gemini API anahtarını güvenli tutmak için proxy kullanıyoruz:
   ```bash
   cd functions
   npm install
   firebase functions:secrets:set GEMINI_API_KEY # Kendi API anahtarınızı girin
   firebase deploy --only functions
   ```

   Maliyet kontrolü için proxy şu ortam değişkenlerini okur (`functions/.env` dosyasına yazılabilir):

   | Değişken | Varsayılan | Açıklama |
   | --- | --- | --- |
   | `GEMINI_MODEL` | `gemini-3.5-flash-lite` | Kullanılan model |
   | `MAX_OUTPUT_TOKENS` | `2048` | Tek cevabın üst sınırı (düşünme token'ları dahil) |
   | `DAILY_LIMIT_PER_USER` | `5` | Kullanıcı başına 24 saatteki başarılı istek |
   | `GLOBAL_DAILY_LIMIT` | `2000` | Tüm kullanıcılar için günlük (UTC) toplam; `0` = sınırsız |

   Kullanıcılar hesap açmaz; sınırlar uygulamanın otomatik anonim Firebase kimliğine göre tutulur.

4. **Uygulamayı Başlatın:**
   Uygulamayı backend URL'inizle çalıştırmayı unutmayın:
   ```bash
   flutter run --dart-define=ROAST_PROXY_BASE_URL=https://<REGION>-<PROJECT_ID>.cloudfunctions.net
   ```

---

## 🛡️ Güvenlik

Bu uygulama, **Gemini API Key**'i asla istemci tarafında (kodun içinde) tutmaz. Tüm AI çağrıları Firebase Functions üzerinden proxy edilerek güvenli bir şekilde gerçekleştirilir.

---

## 📸 Ekran Görüntüleri

<p align="center">
  <table border="0">
    <tr>
      <td align="center"><b>Giriş Ekranı</b></td>
      <td align="center"><b>Karakter Seçimi</b></td>
      <td align="center"><b>Roast Sonucu</b></td>
    </tr>
    <tr>
      <td><img src="https://github.com/user-attachments/assets/41a5da6c-bd34-4d2f-add9-e9c4b05d337b" width="250"></td>
      <td><img src="https://github.com/user-attachments/assets/f0c83c77-a991-4fe6-a37a-040b755417f4" width="250"></td>
      <td><img src="https://github.com/user-attachments/assets/b8789b9d-e0bd-4032-89fc-57aae6b39ffc" width="250"></td>
    </tr>
  </table>
</p>

---

## 🤝 Katkıda Bulunma

1. Bu projeyi çatallayın (Fork).
2. Özellik dalınızı oluşturun (`git checkout -b feature/yeniOzellik`).
3. Değişikliklerinizi kaydedin (`git commit -am 'Yeni özellik eklendi'`).
4. Dalınıza gönderin (`git push origin feature/yeniOzellik`).
5. Bir Çekme İsteği (Pull Request) oluşturun.

---

## 📄 Lisans

Bu proje MIT Lisansı altında lisanslanmıştır. Detaylar için [LICENSE](LICENSE) dosyasına göz atın.

---

**Geliştirici:** [Enes Karaca](https://github.com/EnesKaraca44)
