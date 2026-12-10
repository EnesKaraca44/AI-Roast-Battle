import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr')
  ];

  /// No description provided for @uygulamaAdi.
  ///
  /// In tr, this message translates to:
  /// **'Kapak Olsun'**
  String get uygulamaAdi;

  /// No description provided for @battleSonucu.
  ///
  /// In tr, this message translates to:
  /// **'Kapışma Sonucu'**
  String get battleSonucu;

  /// No description provided for @hakem.
  ///
  /// In tr, this message translates to:
  /// **'Hakem'**
  String get hakem;

  /// No description provided for @kazanan.
  ///
  /// In tr, this message translates to:
  /// **'Kazanan'**
  String get kazanan;

  /// No description provided for @yarismaci.
  ///
  /// In tr, this message translates to:
  /// **'Yarışmacı'**
  String get yarismaci;

  /// No description provided for @savasiPaylas.
  ///
  /// In tr, this message translates to:
  /// **'Kapışmayı Paylaş'**
  String get savasiPaylas;

  /// No description provided for @hazirlaniyor.
  ///
  /// In tr, this message translates to:
  /// **'Hazırlanıyor…'**
  String get hazirlaniyor;

  /// No description provided for @tekrarSavas.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Kapış'**
  String get tekrarSavas;

  /// No description provided for @paylasilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşılamadı.'**
  String get paylasilamadi;

  /// No description provided for @paylasMesaj.
  ///
  /// In tr, this message translates to:
  /// **'🔥 Arkadaşımla fena kapıştık! Kim kazandı dersin? #RoastBattle #KapakOlsun'**
  String get paylasMesaj;

  /// No description provided for @anaSayfaBaslik.
  ///
  /// In tr, this message translates to:
  /// **'AI Roast Battle'**
  String get anaSayfaBaslik;

  /// No description provided for @fotoSec.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf Seç'**
  String get fotoSec;

  /// No description provided for @savasBaslat.
  ///
  /// In tr, this message translates to:
  /// **'Kapışmayı Başlat'**
  String get savasBaslat;

  /// No description provided for @analizEdiliyor.
  ///
  /// In tr, this message translates to:
  /// **'Analiz ediliyor…'**
  String get analizEdiliyor;

  /// No description provided for @karakterSec.
  ///
  /// In tr, this message translates to:
  /// **'Bir hakem seç'**
  String get karakterSec;

  /// No description provided for @onboardingHosGeldinizBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Kapak Olsun\'a hoş geldin'**
  String get onboardingHosGeldinizBaslik;

  /// No description provided for @onboardingHosGeldinizAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Bir fotoğraf yükle, yapay zekâ seni ya da arkadaşını acımadan kapaklasın.'**
  String get onboardingHosGeldinizAciklama;

  /// No description provided for @onboardingJudgeSecinBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Hakemini seç'**
  String get onboardingJudgeSecinBaslik;

  /// No description provided for @onboardingJudgeSecinAciklama.
  ///
  /// In tr, this message translates to:
  /// **'20\'ye yakın karakter arasından seç ya da kendi hakemini yarat. Her birinin kendine has bir dili var.'**
  String get onboardingJudgeSecinAciklama;

  /// No description provided for @onboardingZafereUlasinBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Kapış ve paylaş'**
  String get onboardingZafereUlasinBaslik;

  /// No description provided for @onboardingZafereUlasinAciklama.
  ///
  /// In tr, this message translates to:
  /// **'İki fotoğrafı kapıştır, kazananı yapay zekâ seçsin. Sonucu paylaş, vitrine taşı.'**
  String get onboardingZafereUlasinAciklama;

  /// No description provided for @onboardingSonraki.
  ///
  /// In tr, this message translates to:
  /// **'Devam'**
  String get onboardingSonraki;

  /// No description provided for @onboardingAtla.
  ///
  /// In tr, this message translates to:
  /// **'Atla'**
  String get onboardingAtla;

  /// No description provided for @onboardingBaslayalim.
  ///
  /// In tr, this message translates to:
  /// **'Hadi Başlayalım'**
  String get onboardingBaslayalim;

  /// No description provided for @vitrinBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Onur Tablosu'**
  String get vitrinBaslik;

  /// No description provided for @vitrinAltBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Topluluğun en iyi kapakları'**
  String get vitrinAltBaslik;

  /// No description provided for @vitrinBosBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Henüz paylaşılan kapak yok'**
  String get vitrinBosBaslik;

  /// No description provided for @vitrinBosAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Onur Tablosu\'nda yerini al: ilk kapağını yap ve toplulukla paylaş.'**
  String get vitrinBosAciklama;

  /// No description provided for @vitrinBosAksiyon.
  ///
  /// In tr, this message translates to:
  /// **'İlk Kapağı Yap'**
  String get vitrinBosAksiyon;

  /// No description provided for @vitrinTekrarDene.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Dene'**
  String get vitrinTekrarDene;

  /// No description provided for @vitrinAkisiYenile.
  ///
  /// In tr, this message translates to:
  /// **'Akışı yenile'**
  String get vitrinAkisiYenile;

  /// No description provided for @vitrinTekliBaslik.
  ///
  /// In tr, this message translates to:
  /// **'{karakter} haşladı'**
  String vitrinTekliBaslik(String karakter);

  /// No description provided for @vitrinSavasBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Hakem: {karakter}'**
  String vitrinSavasBaslik(String karakter);

  /// No description provided for @vitrinHataBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Akış yüklenemedi'**
  String get vitrinHataBaslik;

  /// No description provided for @anaOzelKarakterBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Kendi Karakterin'**
  String get anaOzelKarakterBaslik;

  /// No description provided for @anaOzelKarakterAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zekâ seni hangi tarzda kapaklasın? (Örn: \'Huysuz bir tarih profesörü\', \'Aşırı kibar bir uşak\')'**
  String get anaOzelKarakterAciklama;

  /// No description provided for @anaOzelKarakterHint.
  ///
  /// In tr, this message translates to:
  /// **'Karakterini tarif et…'**
  String get anaOzelKarakterHint;

  /// No description provided for @anaOzelKarakterBosHata.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen bir tarif gir'**
  String get anaOzelKarakterBosHata;

  /// No description provided for @iptal.
  ///
  /// In tr, this message translates to:
  /// **'İptal'**
  String get iptal;

  /// No description provided for @tamam.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get tamam;

  /// No description provided for @anaBaglamPozitifVibe.
  ///
  /// In tr, this message translates to:
  /// **'Pozitif Vibe'**
  String get anaBaglamPozitifVibe;

  /// No description provided for @anaBaglamRoastGuclendir.
  ///
  /// In tr, this message translates to:
  /// **'Kapağı Güçlendir'**
  String get anaBaglamRoastGuclendir;

  /// No description provided for @anaBaglamKapakla.
  ///
  /// In tr, this message translates to:
  /// **'Kapakla'**
  String get anaBaglamKapakla;

  /// No description provided for @anaBaglamYucelt.
  ///
  /// In tr, this message translates to:
  /// **'Yücelt'**
  String get anaBaglamYucelt;

  /// No description provided for @anaBaglamPozitifAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Nasıl bir bağınız var? Ona göre daha içten bir şeyler söylesin.'**
  String get anaBaglamPozitifAciklama;

  /// No description provided for @anaBaglamRoastAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Kişiye özel bir kapak için biraz dedikodu ver. Hepsi isteğe bağlı.'**
  String get anaBaglamRoastAciklama;

  /// No description provided for @anaBaglamKisiHint.
  ///
  /// In tr, this message translates to:
  /// **'Bu kişi senin neyin? (Örn: arkadaş, patron)'**
  String get anaBaglamKisiHint;

  /// No description provided for @anaBaglamPozitifOzellikHint.
  ///
  /// In tr, this message translates to:
  /// **'En sevdiğin özelliği ne?'**
  String get anaBaglamPozitifOzellikHint;

  /// No description provided for @anaBaglamNegatifOzellikHint.
  ///
  /// In tr, this message translates to:
  /// **'En sinir olduğun özelliği ne?'**
  String get anaBaglamNegatifOzellikHint;

  /// No description provided for @anaBaglamPozitifSirHint.
  ///
  /// In tr, this message translates to:
  /// **'Neden motivasyona ihtiyacı var?'**
  String get anaBaglamPozitifSirHint;

  /// No description provided for @anaBaglamNegatifSirHint.
  ///
  /// In tr, this message translates to:
  /// **'Bir sırrı var mı? (isteğe bağlı)'**
  String get anaBaglamNegatifSirHint;

  /// No description provided for @anaBaglamBosver.
  ///
  /// In tr, this message translates to:
  /// **'Bağlamsız Devam Et'**
  String get anaBaglamBosver;

  /// No description provided for @anaYeniKapakHazirlaniyor.
  ///
  /// In tr, this message translates to:
  /// **'Yeni kapak hazırlanıyor…'**
  String get anaYeniKapakHazirlaniyor;

  /// No description provided for @anaStiliniSec.
  ///
  /// In tr, this message translates to:
  /// **'Hakemini seç'**
  String get anaStiliniSec;

  /// No description provided for @anaKaydirarakKesfet.
  ///
  /// In tr, this message translates to:
  /// **'Kaydırarak keşfet'**
  String get anaKaydirarakKesfet;

  /// No description provided for @anaTekliKapakBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Tekli Kapak'**
  String get anaTekliKapakBaslik;

  /// No description provided for @anaTekliKapakAltBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Bir fotoğraf seç, hakem konuşsun'**
  String get anaTekliKapakAltBaslik;

  /// No description provided for @anaBattleModuBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Kapışma Modu'**
  String get anaBattleModuBaslik;

  /// No description provided for @anaBattleModuAltBaslik.
  ///
  /// In tr, this message translates to:
  /// **'İki fotoğraf, tek kazanan'**
  String get anaBattleModuAltBaslik;

  /// No description provided for @anaKalanHak.
  ///
  /// In tr, this message translates to:
  /// **'Kalan hak'**
  String get anaKalanHak;

  /// No description provided for @anaYenilenme.
  ///
  /// In tr, this message translates to:
  /// **'Yenilenme'**
  String get anaYenilenme;

  /// No description provided for @anaRoastEtiketi.
  ///
  /// In tr, this message translates to:
  /// **'kapak'**
  String get anaRoastEtiketi;

  /// No description provided for @anaSimulasyonModu.
  ///
  /// In tr, this message translates to:
  /// **'Simülasyon Modu'**
  String get anaSimulasyonModu;

  /// No description provided for @anaSimulasyonAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Kredi harcamadan örnek yanıtlarla dene'**
  String get anaSimulasyonAciklama;

  /// No description provided for @anaSelamlama.
  ///
  /// In tr, this message translates to:
  /// **'Bugün kimi kapaklıyoruz?'**
  String get anaSelamlama;

  /// No description provided for @anaTumunuGor.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get anaTumunuGor;

  /// No description provided for @anaRastgele.
  ///
  /// In tr, this message translates to:
  /// **'Rastgele'**
  String get anaRastgele;

  /// No description provided for @anaNeYapalim.
  ///
  /// In tr, this message translates to:
  /// **'Ne yapmak istersin?'**
  String get anaNeYapalim;

  /// No description provided for @anaSonKapaklar.
  ///
  /// In tr, this message translates to:
  /// **'Son kapakların'**
  String get anaSonKapaklar;

  /// No description provided for @anaHakemAra.
  ///
  /// In tr, this message translates to:
  /// **'Hakem ara…'**
  String get anaHakemAra;

  /// No description provided for @anaHakemBulunamadi.
  ///
  /// In tr, this message translates to:
  /// **'Bu isimde bir hakem yok'**
  String get anaHakemBulunamadi;

  /// No description provided for @anaYukleniyorBaslik.
  ///
  /// In tr, this message translates to:
  /// **'{karakter} düşünüyor…'**
  String anaYukleniyorBaslik(String karakter);

  /// No description provided for @seviyeToplamKapak.
  ///
  /// In tr, this message translates to:
  /// **'Toplam kapak'**
  String get seviyeToplamKapak;

  /// No description provided for @seviyePuan.
  ///
  /// In tr, this message translates to:
  /// **'Savage puanı'**
  String get seviyePuan;

  /// No description provided for @seviyeSonrakiSeviye.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki unvana {puan} puan'**
  String seviyeSonrakiSeviye(int puan);

  /// No description provided for @seviyeMaksimum.
  ///
  /// In tr, this message translates to:
  /// **'Maksimum seviyeye ulaştın'**
  String get seviyeMaksimum;

  /// No description provided for @seviyeYenilenme.
  ///
  /// In tr, this message translates to:
  /// **'{sure} sonra yenilenir'**
  String seviyeYenilenme(String sure);

  /// No description provided for @unvan0.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Kurban'**
  String get unvan0;

  /// No description provided for @unvan1.
  ///
  /// In tr, this message translates to:
  /// **'Sert Derili'**
  String get unvan1;

  /// No description provided for @unvan2.
  ///
  /// In tr, this message translates to:
  /// **'Roast Çırağı'**
  String get unvan2;

  /// No description provided for @unvan3.
  ///
  /// In tr, this message translates to:
  /// **'Laf Cambazı'**
  String get unvan3;

  /// No description provided for @unvan4.
  ///
  /// In tr, this message translates to:
  /// **'Savage Master'**
  String get unvan4;

  /// No description provided for @unvan5.
  ///
  /// In tr, this message translates to:
  /// **'Efsanevi Yıkılmaz'**
  String get unvan5;

  /// No description provided for @sonucVitrineGonderBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Vitrine Gönder'**
  String get sonucVitrineGonderBaslik;

  /// No description provided for @sonucVitrineGonderAciklamaTekli.
  ///
  /// In tr, this message translates to:
  /// **'Bu kapağı tüm dünya görsün mü?'**
  String get sonucVitrineGonderAciklamaTekli;

  /// No description provided for @sonucVitrineGonderAciklamaSavas.
  ///
  /// In tr, this message translates to:
  /// **'Bu kapışmayı tüm dünya görsün mü?'**
  String get sonucVitrineGonderAciklamaSavas;

  /// No description provided for @sonucAnonimPaylas.
  ///
  /// In tr, this message translates to:
  /// **'Anonim paylaş'**
  String get sonucAnonimPaylas;

  /// No description provided for @sonucIsim.
  ///
  /// In tr, this message translates to:
  /// **'İsmin'**
  String get sonucIsim;

  /// No description provided for @sonucIsimOrnek.
  ///
  /// In tr, this message translates to:
  /// **'Roaster 123'**
  String get sonucIsimOrnek;

  /// No description provided for @sonucPaylas.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get sonucPaylas;

  /// No description provided for @sonucAnonimRoaster.
  ///
  /// In tr, this message translates to:
  /// **'Anonim Roaster'**
  String get sonucAnonimRoaster;

  /// No description provided for @sonucIsimsiz.
  ///
  /// In tr, this message translates to:
  /// **'İsimsiz'**
  String get sonucIsimsiz;

  /// No description provided for @sonucPaylasHata.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşım hazırlanırken bir hata oluştu: {error}'**
  String sonucPaylasHata(Object error);

  /// No description provided for @sonucPaylasHataKisa.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşılamadı: {error}'**
  String sonucPaylasHataKisa(Object error);

  /// No description provided for @sonucVitrineEklendi.
  ///
  /// In tr, this message translates to:
  /// **'Vitrine eklendi! 🔥'**
  String get sonucVitrineEklendi;

  /// No description provided for @sonucTekrar.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Fotoğraf'**
  String get sonucTekrar;

  /// No description provided for @sonucPaylasButon.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get sonucPaylasButon;

  /// No description provided for @sonucVitrineGonderGlobal.
  ///
  /// In tr, this message translates to:
  /// **'Vitrine Gönder'**
  String get sonucVitrineGonderGlobal;

  /// No description provided for @sonucFarkliKarakterSec.
  ///
  /// In tr, this message translates to:
  /// **'Farklı hakem seç'**
  String get sonucFarkliKarakterSec;

  /// No description provided for @sonucAyniFotoFarkliKarakter.
  ///
  /// In tr, this message translates to:
  /// **'Aynı fotoğrafı başka hakeme ver'**
  String get sonucAyniFotoFarkliKarakter;

  /// No description provided for @sonucHakemKarari.
  ///
  /// In tr, this message translates to:
  /// **'Hakemin sözü'**
  String get sonucHakemKarari;

  /// No description provided for @sonucKopyalandi.
  ///
  /// In tr, this message translates to:
  /// **'Kapak panoya kopyalandı'**
  String get sonucKopyalandi;

  /// No description provided for @savasSonucPaylasButon.
  ///
  /// In tr, this message translates to:
  /// **'Sonucu Paylaş'**
  String get savasSonucPaylasButon;

  /// No description provided for @savasSonucYeniSavas.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Kapışma'**
  String get savasSonucYeniSavas;

  /// No description provided for @savasArena.
  ///
  /// In tr, this message translates to:
  /// **'Kapışma Arenası'**
  String get savasArena;

  /// No description provided for @savasResmiKarar.
  ///
  /// In tr, this message translates to:
  /// **'Hakem kararı'**
  String get savasResmiKarar;

  /// No description provided for @savasSkorTablosu.
  ///
  /// In tr, this message translates to:
  /// **'Skor tablosu'**
  String get savasSkorTablosu;

  /// No description provided for @savasYarismaciNo.
  ///
  /// In tr, this message translates to:
  /// **'{index}. Yarışmacı'**
  String savasYarismaciNo(int index);

  /// No description provided for @gecmisBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş'**
  String get gecmisBaslik;

  /// No description provided for @gecmisAltBaslik.
  ///
  /// In tr, this message translates to:
  /// **'{count} kapak kayıtlı'**
  String gecmisAltBaslik(int count);

  /// No description provided for @gecmisTemizleBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Geçmişi temizle'**
  String get gecmisTemizleBaslik;

  /// No description provided for @gecmisTemizleAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Tüm kapak geçmişin silinecek. Emin misin?'**
  String get gecmisTemizleAciklama;

  /// No description provided for @gecmisTemizleOnay.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get gecmisTemizleOnay;

  /// No description provided for @gecmisTemizlendi.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş temizlendi'**
  String get gecmisTemizlendi;

  /// No description provided for @gecmisBosBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Henüz kapak geçmişin yok'**
  String get gecmisBosBaslik;

  /// No description provided for @gecmisBosAciklama.
  ///
  /// In tr, this message translates to:
  /// **'İlk kapağını yaptığında burada görünecek.'**
  String get gecmisBosAciklama;

  /// No description provided for @gecmisHemenBasla.
  ///
  /// In tr, this message translates to:
  /// **'Hemen Başla'**
  String get gecmisHemenBasla;

  /// No description provided for @gecmisKopyala.
  ///
  /// In tr, this message translates to:
  /// **'Kopyala'**
  String get gecmisKopyala;

  /// No description provided for @gecmisPanoyaKopyalandi.
  ///
  /// In tr, this message translates to:
  /// **'Panoya kopyalandı'**
  String get gecmisPanoyaKopyalandi;

  /// No description provided for @gecmisAzOnce.
  ///
  /// In tr, this message translates to:
  /// **'Az önce'**
  String get gecmisAzOnce;

  /// No description provided for @gecmisDakikaOnce.
  ///
  /// In tr, this message translates to:
  /// **'{count} dk önce'**
  String gecmisDakikaOnce(int count);

  /// No description provided for @gecmisSaatOnce.
  ///
  /// In tr, this message translates to:
  /// **'{count} saat önce'**
  String gecmisSaatOnce(int count);

  /// No description provided for @gecmisGunOnce.
  ///
  /// In tr, this message translates to:
  /// **'{count} gün önce'**
  String gecmisGunOnce(int count);

  /// No description provided for @gecmisAra.
  ///
  /// In tr, this message translates to:
  /// **'Kapaklarda ara…'**
  String get gecmisAra;

  /// No description provided for @gecmisFiltreTumu.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get gecmisFiltreTumu;

  /// No description provided for @gecmisFiltreFavoriler.
  ///
  /// In tr, this message translates to:
  /// **'Favoriler'**
  String get gecmisFiltreFavoriler;

  /// No description provided for @gecmisSonucYok.
  ///
  /// In tr, this message translates to:
  /// **'Eşleşen kapak bulunamadı'**
  String get gecmisSonucYok;

  /// No description provided for @gecmisSilindi.
  ///
  /// In tr, this message translates to:
  /// **'Kapak silindi'**
  String get gecmisSilindi;

  /// No description provided for @gecmisGeriAl.
  ///
  /// In tr, this message translates to:
  /// **'Geri al'**
  String get gecmisGeriAl;

  /// No description provided for @gecmisPaylas.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get gecmisPaylas;

  /// No description provided for @gecmisSil.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get gecmisSil;

  /// No description provided for @gecmisFavoriEkle.
  ///
  /// In tr, this message translates to:
  /// **'Favorilere ekle'**
  String get gecmisFavoriEkle;

  /// No description provided for @gecmisFavoriCikar.
  ///
  /// In tr, this message translates to:
  /// **'Favorilerden çıkar'**
  String get gecmisFavoriCikar;

  /// No description provided for @savasHazirlikBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Kapışma'**
  String get savasHazirlikBaslik;

  /// No description provided for @savasHazirlikIkiKurban.
  ///
  /// In tr, this message translates to:
  /// **'İki kurban seç'**
  String get savasHazirlikIkiKurban;

  /// No description provided for @savasHazirlikAltYazi.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zekâ ikisini de kapaklayacak ve kazananı ilan edecek.'**
  String get savasHazirlikAltYazi;

  /// No description provided for @savasHazirlikBaslat.
  ///
  /// In tr, this message translates to:
  /// **'Kapışmayı Başlat'**
  String get savasHazirlikBaslat;

  /// No description provided for @savasHazirlikHakemSec.
  ///
  /// In tr, this message translates to:
  /// **'Hakemi seç'**
  String get savasHazirlikHakemSec;

  /// No description provided for @savasHazirlikHakemStili.
  ///
  /// In tr, this message translates to:
  /// **'Hakem Stili'**
  String get savasHazirlikHakemStili;

  /// No description provided for @savasHazirlikHakemAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Kapışmayı kim yönetsin? (Örn: \'Çok elit bir moda eleştirmeni\', \'Sokak jargonlu bir abi\')'**
  String get savasHazirlikHakemAciklama;

  /// No description provided for @savasHazirlikHakemHint.
  ///
  /// In tr, this message translates to:
  /// **'Hakemini tarif et…'**
  String get savasHazirlikHakemHint;

  /// No description provided for @savasHazirlikBaslatButon.
  ///
  /// In tr, this message translates to:
  /// **'Başlat'**
  String get savasHazirlikBaslatButon;

  /// No description provided for @savasHazirlikKurbanEtiket.
  ///
  /// In tr, this message translates to:
  /// **'{index}. Kurban'**
  String savasHazirlikKurbanEtiket(int index);

  /// No description provided for @savasHazirlikFotoEkle.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf ekle'**
  String get savasHazirlikFotoEkle;

  /// No description provided for @savasHazirlikIkiFotoGerekli.
  ///
  /// In tr, this message translates to:
  /// **'Başlamak için iki fotoğraf da gerekli'**
  String get savasHazirlikIkiFotoGerekli;

  /// No description provided for @ayarlarBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get ayarlarBaslik;

  /// No description provided for @ayarlarDilSecimiBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Dil Seçimi / Language'**
  String get ayarlarDilSecimiBaslik;

  /// No description provided for @ayarlarTurkce.
  ///
  /// In tr, this message translates to:
  /// **'Türkçe'**
  String get ayarlarTurkce;

  /// No description provided for @ayarlarIngilizce.
  ///
  /// In tr, this message translates to:
  /// **'English'**
  String get ayarlarIngilizce;

  /// No description provided for @ayarlarVeriSifirlaBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Tüm verileri sıfırla'**
  String get ayarlarVeriSifirlaBaslik;

  /// No description provided for @ayarlarVeriSifirlaAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Tüm geçmişin, favorilerin ve istatistiklerin kalıcı olarak silinecek. Bu işlem geri alınamaz.'**
  String get ayarlarVeriSifirlaAciklama;

  /// No description provided for @ayarlarVazgec.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get ayarlarVazgec;

  /// No description provided for @ayarlarEvetSil.
  ///
  /// In tr, this message translates to:
  /// **'Evet, Sil'**
  String get ayarlarEvetSil;

  /// No description provided for @ayarlarVerilerTemizlendi.
  ///
  /// In tr, this message translates to:
  /// **'Tüm veriler temizlendi.'**
  String get ayarlarVerilerTemizlendi;

  /// No description provided for @ayarlarGorunum.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm'**
  String get ayarlarGorunum;

  /// No description provided for @ayarlarTema.
  ///
  /// In tr, this message translates to:
  /// **'Tema'**
  String get ayarlarTema;

  /// No description provided for @ayarlarTemaSistem.
  ///
  /// In tr, this message translates to:
  /// **'Sistem'**
  String get ayarlarTemaSistem;

  /// No description provided for @ayarlarTemaKaranlik.
  ///
  /// In tr, this message translates to:
  /// **'Karanlık'**
  String get ayarlarTemaKaranlik;

  /// No description provided for @ayarlarTemaAydinlik.
  ///
  /// In tr, this message translates to:
  /// **'Aydınlık'**
  String get ayarlarTemaAydinlik;

  /// No description provided for @ayarlarDil.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get ayarlarDil;

  /// No description provided for @ayarlarTercihler.
  ///
  /// In tr, this message translates to:
  /// **'Tercihler'**
  String get ayarlarTercihler;

  /// No description provided for @ayarlarBildirimler.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler'**
  String get ayarlarBildirimler;

  /// No description provided for @ayarlarTitresim.
  ///
  /// In tr, this message translates to:
  /// **'Titreşim ve haptik'**
  String get ayarlarTitresim;

  /// No description provided for @ayarlarSimulasyonAlt.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek yapay zekâ yerine örnek yanıtlar'**
  String get ayarlarSimulasyonAlt;

  /// No description provided for @ayarlarHakkinda.
  ///
  /// In tr, this message translates to:
  /// **'Hakkında'**
  String get ayarlarHakkinda;

  /// No description provided for @ayarlarGizlilik.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik Politikası'**
  String get ayarlarGizlilik;

  /// No description provided for @ayarlarSurum.
  ///
  /// In tr, this message translates to:
  /// **'Sürüm'**
  String get ayarlarSurum;

  /// No description provided for @ayarlarUygulamayiPaylas.
  ///
  /// In tr, this message translates to:
  /// **'Arkadaşlarına öner'**
  String get ayarlarUygulamayiPaylas;

  /// No description provided for @ayarlarUygulamayiPaylasAlt.
  ///
  /// In tr, this message translates to:
  /// **'Kapak Olsun\'u paylaş'**
  String get ayarlarUygulamayiPaylasAlt;

  /// No description provided for @ayarlarPaylasMesaji.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zekâ beni fena kapakladı 😂 Sen de dene: Kapak Olsun #KapakOlsun'**
  String get ayarlarPaylasMesaji;

  /// No description provided for @ayarlarVeriGuvenlik.
  ///
  /// In tr, this message translates to:
  /// **'Veri ve güvenlik'**
  String get ayarlarVeriGuvenlik;

  /// No description provided for @ayarlarSifirlaAlt.
  ///
  /// In tr, this message translates to:
  /// **'Geçmişi ve istatistikleri kalıcı olarak siler'**
  String get ayarlarSifirlaAlt;

  /// No description provided for @kaynakBaslik.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğrafı nereden alalım?'**
  String get kaynakBaslik;

  /// No description provided for @kaynakAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Yüzün net göründüğü fotoğraflar en iyi sonucu verir.'**
  String get kaynakAciklama;

  /// No description provided for @kaynakKamera.
  ///
  /// In tr, this message translates to:
  /// **'Kamera'**
  String get kaynakKamera;

  /// No description provided for @kaynakGaleri.
  ///
  /// In tr, this message translates to:
  /// **'Galeri'**
  String get kaynakGaleri;

  /// No description provided for @simulasyonBanner.
  ///
  /// In tr, this message translates to:
  /// **'Simülasyon modu · örnek yanıtlar'**
  String get simulasyonBanner;

  /// No description provided for @navAnaSayfa.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfa'**
  String get navAnaSayfa;

  /// No description provided for @navVitrin.
  ///
  /// In tr, this message translates to:
  /// **'Onur Tablosu'**
  String get navVitrin;

  /// No description provided for @navGecmis.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş'**
  String get navGecmis;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'tr': return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
