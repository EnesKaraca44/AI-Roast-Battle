// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get uygulamaAdi => 'Kapak Olsun';

  @override
  String get battleSonucu => 'Kapışma Sonucu';

  @override
  String get hakem => 'Hakem';

  @override
  String get kazanan => 'Kazanan';

  @override
  String get yarismaci => 'Yarışmacı';

  @override
  String get savasiPaylas => 'Kapışmayı Paylaş';

  @override
  String get hazirlaniyor => 'Hazırlanıyor…';

  @override
  String get tekrarSavas => 'Tekrar Kapış';

  @override
  String get paylasilamadi => 'Paylaşılamadı.';

  @override
  String get paylasMesaj => '🔥 Arkadaşımla fena kapıştık! Kim kazandı dersin? #RoastBattle #KapakOlsun';

  @override
  String get anaSayfaBaslik => 'AI Roast Battle';

  @override
  String get fotoSec => 'Fotoğraf Seç';

  @override
  String get savasBaslat => 'Kapışmayı Başlat';

  @override
  String get analizEdiliyor => 'Analiz ediliyor…';

  @override
  String get karakterSec => 'Bir hakem seç';

  @override
  String get onboardingHosGeldinizBaslik => 'Kapak Olsun\'a hoş geldin';

  @override
  String get onboardingHosGeldinizAciklama => 'Bir fotoğraf yükle, yapay zekâ seni ya da arkadaşını acımadan kapaklasın.';

  @override
  String get onboardingJudgeSecinBaslik => 'Hakemini seç';

  @override
  String get onboardingJudgeSecinAciklama => '20\'ye yakın karakter arasından seç ya da kendi hakemini yarat. Her birinin kendine has bir dili var.';

  @override
  String get onboardingZafereUlasinBaslik => 'Kapış ve paylaş';

  @override
  String get onboardingZafereUlasinAciklama => 'İki fotoğrafı kapıştır, kazananı yapay zekâ seçsin. Sonucu paylaş, vitrine taşı.';

  @override
  String get onboardingSonraki => 'Devam';

  @override
  String get onboardingAtla => 'Atla';

  @override
  String get onboardingBaslayalim => 'Hadi Başlayalım';

  @override
  String get vitrinBaslik => 'Onur Tablosu';

  @override
  String get vitrinAltBaslik => 'Topluluğun en iyi kapakları';

  @override
  String get vitrinBosBaslik => 'Henüz paylaşılan kapak yok';

  @override
  String get vitrinBosAciklama => 'Onur Tablosu\'nda yerini al: ilk kapağını yap ve toplulukla paylaş.';

  @override
  String get vitrinBosAksiyon => 'İlk Kapağı Yap';

  @override
  String get vitrinTekrarDene => 'Tekrar Dene';

  @override
  String get vitrinAkisiYenile => 'Akışı yenile';

  @override
  String vitrinTekliBaslik(String karakter) {
    return '$karakter haşladı';
  }

  @override
  String vitrinSavasBaslik(String karakter) {
    return 'Hakem: $karakter';
  }

  @override
  String get vitrinHataBaslik => 'Akış yüklenemedi';

  @override
  String get anaOzelKarakterBaslik => 'Kendi Karakterin';

  @override
  String get anaOzelKarakterAciklama => 'Yapay zekâ seni hangi tarzda kapaklasın? (Örn: \'Huysuz bir tarih profesörü\', \'Aşırı kibar bir uşak\')';

  @override
  String get anaOzelKarakterHint => 'Karakterini tarif et…';

  @override
  String get anaOzelKarakterBosHata => 'Lütfen bir tarif gir';

  @override
  String get iptal => 'İptal';

  @override
  String get tamam => 'Tamam';

  @override
  String get anaBaglamPozitifVibe => 'Pozitif Vibe';

  @override
  String get anaBaglamRoastGuclendir => 'Kapağı Güçlendir';

  @override
  String get anaBaglamKapakla => 'Kapakla';

  @override
  String get anaBaglamYucelt => 'Yücelt';

  @override
  String get anaBaglamPozitifAciklama => 'Nasıl bir bağınız var? Ona göre daha içten bir şeyler söylesin.';

  @override
  String get anaBaglamRoastAciklama => 'Kişiye özel bir kapak için biraz dedikodu ver. Hepsi isteğe bağlı.';

  @override
  String get anaBaglamKisiHint => 'Bu kişi senin neyin? (Örn: arkadaş, patron)';

  @override
  String get anaBaglamPozitifOzellikHint => 'En sevdiğin özelliği ne?';

  @override
  String get anaBaglamNegatifOzellikHint => 'En sinir olduğun özelliği ne?';

  @override
  String get anaBaglamPozitifSirHint => 'Neden motivasyona ihtiyacı var?';

  @override
  String get anaBaglamNegatifSirHint => 'Bir sırrı var mı? (isteğe bağlı)';

  @override
  String get anaBaglamBosver => 'Bağlamsız Devam Et';

  @override
  String get anaYeniKapakHazirlaniyor => 'Yeni kapak hazırlanıyor…';

  @override
  String get anaStiliniSec => 'Hakemini seç';

  @override
  String get anaKaydirarakKesfet => 'Kaydırarak keşfet';

  @override
  String get anaTekliKapakBaslik => 'Tekli Kapak';

  @override
  String get anaTekliKapakAltBaslik => 'Bir fotoğraf seç, hakem konuşsun';

  @override
  String get anaBattleModuBaslik => 'Kapışma Modu';

  @override
  String get anaBattleModuAltBaslik => 'İki fotoğraf, tek kazanan';

  @override
  String get anaKalanHak => 'Kalan hak';

  @override
  String get anaYenilenme => 'Yenilenme';

  @override
  String get anaRoastEtiketi => 'kapak';

  @override
  String get anaSimulasyonModu => 'Simülasyon Modu';

  @override
  String get anaSimulasyonAciklama => 'Kredi harcamadan örnek yanıtlarla dene';

  @override
  String get anaSelamlama => 'Bugün kimi kapaklıyoruz?';

  @override
  String get anaTumunuGor => 'Tümü';

  @override
  String get anaRastgele => 'Rastgele';

  @override
  String get anaNeYapalim => 'Ne yapmak istersin?';

  @override
  String get anaSonKapaklar => 'Son kapakların';

  @override
  String get anaHakemAra => 'Hakem ara…';

  @override
  String get anaHakemBulunamadi => 'Bu isimde bir hakem yok';

  @override
  String anaYukleniyorBaslik(String karakter) {
    return '$karakter düşünüyor…';
  }

  @override
  String get seviyeToplamKapak => 'Toplam kapak';

  @override
  String get seviyePuan => 'Savage puanı';

  @override
  String seviyeSonrakiSeviye(int puan) {
    return 'Sonraki unvana $puan puan';
  }

  @override
  String get seviyeMaksimum => 'Maksimum seviyeye ulaştın';

  @override
  String seviyeYenilenme(String sure) {
    return '$sure sonra yenilenir';
  }

  @override
  String get unvan0 => 'Yeni Kurban';

  @override
  String get unvan1 => 'Sert Derili';

  @override
  String get unvan2 => 'Roast Çırağı';

  @override
  String get unvan3 => 'Laf Cambazı';

  @override
  String get unvan4 => 'Savage Master';

  @override
  String get unvan5 => 'Efsanevi Yıkılmaz';

  @override
  String get sonucVitrineGonderBaslik => 'Vitrine Gönder';

  @override
  String get sonucVitrineGonderAciklamaTekli => 'Bu kapağı tüm dünya görsün mü?';

  @override
  String get sonucVitrineGonderAciklamaSavas => 'Bu kapışmayı tüm dünya görsün mü?';

  @override
  String get sonucAnonimPaylas => 'Anonim paylaş';

  @override
  String get sonucIsim => 'İsmin';

  @override
  String get sonucIsimOrnek => 'Roaster 123';

  @override
  String get sonucPaylas => 'Paylaş';

  @override
  String get sonucAnonimRoaster => 'Anonim Roaster';

  @override
  String get sonucIsimsiz => 'İsimsiz';

  @override
  String sonucPaylasHata(Object error) {
    return 'Paylaşım hazırlanırken bir hata oluştu: $error';
  }

  @override
  String sonucPaylasHataKisa(Object error) {
    return 'Paylaşılamadı: $error';
  }

  @override
  String get sonucVitrineEklendi => 'Vitrine eklendi! 🔥';

  @override
  String get sonucTekrar => 'Yeni Fotoğraf';

  @override
  String get sonucPaylasButon => 'Paylaş';

  @override
  String get sonucVitrineGonderGlobal => 'Vitrine Gönder';

  @override
  String get sonucFarkliKarakterSec => 'Farklı hakem seç';

  @override
  String get sonucAyniFotoFarkliKarakter => 'Aynı fotoğrafı başka hakeme ver';

  @override
  String get sonucHakemKarari => 'Hakemin sözü';

  @override
  String get sonucKopyalandi => 'Kapak panoya kopyalandı';

  @override
  String get savasSonucPaylasButon => 'Sonucu Paylaş';

  @override
  String get savasSonucYeniSavas => 'Yeni Kapışma';

  @override
  String get savasArena => 'Kapışma Arenası';

  @override
  String get savasResmiKarar => 'Hakem kararı';

  @override
  String get savasSkorTablosu => 'Skor tablosu';

  @override
  String savasYarismaciNo(int index) {
    return '$index. Yarışmacı';
  }

  @override
  String get gecmisBaslik => 'Geçmiş';

  @override
  String gecmisAltBaslik(int count) {
    return '$count kapak kayıtlı';
  }

  @override
  String get gecmisTemizleBaslik => 'Geçmişi temizle';

  @override
  String get gecmisTemizleAciklama => 'Tüm kapak geçmişin silinecek. Emin misin?';

  @override
  String get gecmisTemizleOnay => 'Temizle';

  @override
  String get gecmisTemizlendi => 'Geçmiş temizlendi';

  @override
  String get gecmisBosBaslik => 'Henüz kapak geçmişin yok';

  @override
  String get gecmisBosAciklama => 'İlk kapağını yaptığında burada görünecek.';

  @override
  String get gecmisHemenBasla => 'Hemen Başla';

  @override
  String get gecmisKopyala => 'Kopyala';

  @override
  String get gecmisPanoyaKopyalandi => 'Panoya kopyalandı';

  @override
  String get gecmisAzOnce => 'Az önce';

  @override
  String gecmisDakikaOnce(int count) {
    return '$count dk önce';
  }

  @override
  String gecmisSaatOnce(int count) {
    return '$count saat önce';
  }

  @override
  String gecmisGunOnce(int count) {
    return '$count gün önce';
  }

  @override
  String get gecmisAra => 'Kapaklarda ara…';

  @override
  String get gecmisFiltreTumu => 'Tümü';

  @override
  String get gecmisFiltreFavoriler => 'Favoriler';

  @override
  String get gecmisSonucYok => 'Eşleşen kapak bulunamadı';

  @override
  String get gecmisSilindi => 'Kapak silindi';

  @override
  String get gecmisGeriAl => 'Geri al';

  @override
  String get gecmisPaylas => 'Paylaş';

  @override
  String get gecmisSil => 'Sil';

  @override
  String get gecmisFavoriEkle => 'Favorilere ekle';

  @override
  String get gecmisFavoriCikar => 'Favorilerden çıkar';

  @override
  String get savasHazirlikBaslik => 'Kapışma';

  @override
  String get savasHazirlikIkiKurban => 'İki kurban seç';

  @override
  String get savasHazirlikAltYazi => 'Yapay zekâ ikisini de kapaklayacak ve kazananı ilan edecek.';

  @override
  String get savasHazirlikBaslat => 'Kapışmayı Başlat';

  @override
  String get savasHazirlikHakemSec => 'Hakemi seç';

  @override
  String get savasHazirlikHakemStili => 'Hakem Stili';

  @override
  String get savasHazirlikHakemAciklama => 'Kapışmayı kim yönetsin? (Örn: \'Çok elit bir moda eleştirmeni\', \'Sokak jargonlu bir abi\')';

  @override
  String get savasHazirlikHakemHint => 'Hakemini tarif et…';

  @override
  String get savasHazirlikBaslatButon => 'Başlat';

  @override
  String savasHazirlikKurbanEtiket(int index) {
    return '$index. Kurban';
  }

  @override
  String get savasHazirlikFotoEkle => 'Fotoğraf ekle';

  @override
  String get savasHazirlikIkiFotoGerekli => 'Başlamak için iki fotoğraf da gerekli';

  @override
  String get ayarlarBaslik => 'Ayarlar';

  @override
  String get ayarlarDilSecimiBaslik => 'Dil Seçimi / Language';

  @override
  String get ayarlarTurkce => 'Türkçe';

  @override
  String get ayarlarIngilizce => 'English';

  @override
  String get ayarlarVeriSifirlaBaslik => 'Tüm verileri sıfırla';

  @override
  String get ayarlarVeriSifirlaAciklama => 'Tüm geçmişin, favorilerin ve istatistiklerin kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get ayarlarVazgec => 'Vazgeç';

  @override
  String get ayarlarEvetSil => 'Evet, Sil';

  @override
  String get ayarlarVerilerTemizlendi => 'Tüm veriler temizlendi.';

  @override
  String get ayarlarGorunum => 'Görünüm';

  @override
  String get ayarlarTema => 'Tema';

  @override
  String get ayarlarTemaSistem => 'Sistem';

  @override
  String get ayarlarTemaKaranlik => 'Karanlık';

  @override
  String get ayarlarTemaAydinlik => 'Aydınlık';

  @override
  String get ayarlarDil => 'Dil';

  @override
  String get ayarlarTercihler => 'Tercihler';

  @override
  String get ayarlarBildirimler => 'Bildirimler';

  @override
  String get ayarlarTitresim => 'Titreşim ve haptik';

  @override
  String get ayarlarSimulasyonAlt => 'Gerçek yapay zekâ yerine örnek yanıtlar';

  @override
  String get ayarlarHakkinda => 'Hakkında';

  @override
  String get ayarlarGizlilik => 'Gizlilik Politikası';

  @override
  String get ayarlarSurum => 'Sürüm';

  @override
  String get ayarlarUygulamayiPaylas => 'Arkadaşlarına öner';

  @override
  String get ayarlarUygulamayiPaylasAlt => 'Kapak Olsun\'u paylaş';

  @override
  String get ayarlarPaylasMesaji => 'Yapay zekâ beni fena kapakladı 😂 Sen de dene: Kapak Olsun #KapakOlsun';

  @override
  String get ayarlarVeriGuvenlik => 'Veri ve güvenlik';

  @override
  String get ayarlarSifirlaAlt => 'Geçmişi ve istatistikleri kalıcı olarak siler';

  @override
  String get kaynakBaslik => 'Fotoğrafı nereden alalım?';

  @override
  String get kaynakAciklama => 'Yüzün net göründüğü fotoğraflar en iyi sonucu verir.';

  @override
  String get kaynakKamera => 'Kamera';

  @override
  String get kaynakGaleri => 'Galeri';

  @override
  String get simulasyonBanner => 'Simülasyon modu · örnek yanıtlar';

  @override
  String get navAnaSayfa => 'Ana Sayfa';

  @override
  String get navVitrin => 'Onur Tablosu';

  @override
  String get navGecmis => 'Geçmiş';
}
