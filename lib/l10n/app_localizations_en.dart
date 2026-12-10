// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get uygulamaAdi => 'Kapak Olsun';

  @override
  String get battleSonucu => 'Battle Result';

  @override
  String get hakem => 'Judge';

  @override
  String get kazanan => 'Winner';

  @override
  String get yarismaci => 'Player';

  @override
  String get savasiPaylas => 'Share Battle';

  @override
  String get hazirlaniyor => 'Preparing…';

  @override
  String get tekrarSavas => 'Rematch';

  @override
  String get paylasilamadi => 'Could not share.';

  @override
  String get paylasMesaj => '🔥 We had a brutal battle! Who do you think won? #RoastBattle #KapakOlsun';

  @override
  String get anaSayfaBaslik => 'AI Roast Battle';

  @override
  String get fotoSec => 'Select Photo';

  @override
  String get savasBaslat => 'Start Battle';

  @override
  String get analizEdiliyor => 'Analyzing…';

  @override
  String get karakterSec => 'Choose a judge';

  @override
  String get onboardingHosGeldinizBaslik => 'Welcome to Kapak Olsun';

  @override
  String get onboardingHosGeldinizAciklama => 'Upload a photo and let AI roast you — or your friends — without mercy.';

  @override
  String get onboardingJudgeSecinBaslik => 'Choose your judge';

  @override
  String get onboardingJudgeSecinAciklama => 'Pick from about 20 characters or create your own judge. Each one has a voice of its own.';

  @override
  String get onboardingZafereUlasinBaslik => 'Battle and share';

  @override
  String get onboardingZafereUlasinAciklama => 'Pit two photos against each other and let AI pick the winner. Share it or post it to the showcase.';

  @override
  String get onboardingSonraki => 'Continue';

  @override
  String get onboardingAtla => 'Skip';

  @override
  String get onboardingBaslayalim => 'Let\'s Go';

  @override
  String get vitrinBaslik => 'Showcase';

  @override
  String get vitrinAltBaslik => 'The community\'s best roasts';

  @override
  String get vitrinBosBaslik => 'Nothing shared yet';

  @override
  String get vitrinBosAciklama => 'Claim your spot: make your first roast and share it with the community.';

  @override
  String get vitrinBosAksiyon => 'Make the First Roast';

  @override
  String get vitrinTekrarDene => 'Try Again';

  @override
  String get vitrinAkisiYenile => 'Refresh feed';

  @override
  String vitrinTekliBaslik(String karakter) {
    return 'Roasted by $karakter';
  }

  @override
  String vitrinSavasBaslik(String karakter) {
    return 'Judged by $karakter';
  }

  @override
  String get vitrinHataBaslik => 'Couldn\'t load the feed';

  @override
  String get anaOzelKarakterBaslik => 'Your Own Character';

  @override
  String get anaOzelKarakterAciklama => 'How should AI roast you? (e.g. \'A grumpy history professor\', \'An overly polite butler\')';

  @override
  String get anaOzelKarakterHint => 'Describe your character…';

  @override
  String get anaOzelKarakterBosHata => 'Please enter a description';

  @override
  String get iptal => 'Cancel';

  @override
  String get tamam => 'OK';

  @override
  String get anaBaglamPozitifVibe => 'Positive Vibe';

  @override
  String get anaBaglamRoastGuclendir => 'Power Up the Roast';

  @override
  String get anaBaglamKapakla => 'Roast';

  @override
  String get anaBaglamYucelt => 'Uplift';

  @override
  String get anaBaglamPozitifAciklama => 'What is your relationship? It can respond more sincerely.';

  @override
  String get anaBaglamRoastAciklama => 'Give AI some details to make it personal. All optional.';

  @override
  String get anaBaglamKisiHint => 'Who is this person to you? (e.g. friend, boss)';

  @override
  String get anaBaglamPozitifOzellikHint => 'What is your favorite trait?';

  @override
  String get anaBaglamNegatifOzellikHint => 'What annoys you the most?';

  @override
  String get anaBaglamPozitifSirHint => 'Why do they need motivation?';

  @override
  String get anaBaglamNegatifSirHint => 'Any secret? (optional)';

  @override
  String get anaBaglamBosver => 'Continue Without';

  @override
  String get anaYeniKapakHazirlaniyor => 'Preparing a new roast…';

  @override
  String get anaStiliniSec => 'Pick your judge';

  @override
  String get anaKaydirarakKesfet => 'Swipe to explore';

  @override
  String get anaTekliKapakBaslik => 'Single Roast';

  @override
  String get anaTekliKapakAltBaslik => 'Pick a photo, let the judge speak';

  @override
  String get anaBattleModuBaslik => 'Battle Mode';

  @override
  String get anaBattleModuAltBaslik => 'Two photos, one winner';

  @override
  String get anaKalanHak => 'Credits left';

  @override
  String get anaYenilenme => 'Refills in';

  @override
  String get anaRoastEtiketi => 'roasts';

  @override
  String get anaSimulasyonModu => 'Simulation Mode';

  @override
  String get anaSimulasyonAciklama => 'Try with sample responses, no credits spent';

  @override
  String get anaSelamlama => 'Who are we roasting today?';

  @override
  String get anaTumunuGor => 'See all';

  @override
  String get anaRastgele => 'Surprise me';

  @override
  String get anaNeYapalim => 'What do you want to do?';

  @override
  String get anaSonKapaklar => 'Your recent roasts';

  @override
  String get anaHakemAra => 'Search judges…';

  @override
  String get anaHakemBulunamadi => 'No judge with that name';

  @override
  String anaYukleniyorBaslik(String karakter) {
    return '$karakter is thinking…';
  }

  @override
  String get seviyeToplamKapak => 'Total roasts';

  @override
  String get seviyePuan => 'Savage points';

  @override
  String seviyeSonrakiSeviye(int puan) {
    return '$puan pts to next title';
  }

  @override
  String get seviyeMaksimum => 'You\'ve reached the top';

  @override
  String seviyeYenilenme(String sure) {
    return 'Refills in $sure';
  }

  @override
  String get unvan0 => 'Fresh Victim';

  @override
  String get unvan1 => 'Thick Skinned';

  @override
  String get unvan2 => 'Roast Apprentice';

  @override
  String get unvan3 => 'Wordsmith';

  @override
  String get unvan4 => 'Savage Master';

  @override
  String get unvan5 => 'Legendary Unbreakable';

  @override
  String get sonucVitrineGonderBaslik => 'Send to Showcase';

  @override
  String get sonucVitrineGonderAciklamaTekli => 'Want everyone to see this roast?';

  @override
  String get sonucVitrineGonderAciklamaSavas => 'Do you want the whole world to see this battle?';

  @override
  String get sonucAnonimPaylas => 'Share anonymously';

  @override
  String get sonucIsim => 'Your name';

  @override
  String get sonucIsimOrnek => 'Roaster 123';

  @override
  String get sonucPaylas => 'Share';

  @override
  String get sonucAnonimRoaster => 'Anonymous Roaster';

  @override
  String get sonucIsimsiz => 'Nameless';

  @override
  String sonucPaylasHata(Object error) {
    return 'An error occurred while preparing share: $error';
  }

  @override
  String sonucPaylasHataKisa(Object error) {
    return 'Could not share: $error';
  }

  @override
  String get sonucVitrineEklendi => 'Added to showcase! 🔥';

  @override
  String get sonucTekrar => 'New Photo';

  @override
  String get sonucPaylasButon => 'Share';

  @override
  String get sonucVitrineGonderGlobal => 'Post to Showcase';

  @override
  String get sonucFarkliKarakterSec => 'Choose a different judge';

  @override
  String get sonucAyniFotoFarkliKarakter => 'Same photo, different judge';

  @override
  String get sonucHakemKarari => 'The judge says';

  @override
  String get sonucKopyalandi => 'Roast copied to clipboard';

  @override
  String get savasSonucPaylasButon => 'Share Result';

  @override
  String get savasSonucYeniSavas => 'New Battle';

  @override
  String get savasArena => 'Battle Arena';

  @override
  String get savasResmiKarar => 'Official verdict';

  @override
  String get savasSkorTablosu => 'Scorecard';

  @override
  String savasYarismaciNo(int index) {
    return 'Player $index';
  }

  @override
  String get gecmisBaslik => 'History';

  @override
  String gecmisAltBaslik(int count) {
    return '$count roasts saved';
  }

  @override
  String get gecmisTemizleBaslik => 'Clear history';

  @override
  String get gecmisTemizleAciklama => 'All roast history will be deleted. Are you sure?';

  @override
  String get gecmisTemizleOnay => 'Clear';

  @override
  String get gecmisTemizlendi => 'History cleared';

  @override
  String get gecmisBosBaslik => 'No roast history yet';

  @override
  String get gecmisBosAciklama => 'Your roasts will appear here after your first one.';

  @override
  String get gecmisHemenBasla => 'Start Now';

  @override
  String get gecmisKopyala => 'Copy';

  @override
  String get gecmisPanoyaKopyalandi => 'Copied to clipboard';

  @override
  String get gecmisAzOnce => 'Just now';

  @override
  String gecmisDakikaOnce(int count) {
    return '$count min ago';
  }

  @override
  String gecmisSaatOnce(int count) {
    return '$count hr ago';
  }

  @override
  String gecmisGunOnce(int count) {
    return '$count days ago';
  }

  @override
  String get gecmisAra => 'Search roasts…';

  @override
  String get gecmisFiltreTumu => 'All';

  @override
  String get gecmisFiltreFavoriler => 'Favorites';

  @override
  String get gecmisSonucYok => 'No matching roasts';

  @override
  String get gecmisSilindi => 'Roast deleted';

  @override
  String get gecmisGeriAl => 'Undo';

  @override
  String get gecmisPaylas => 'Share';

  @override
  String get gecmisSil => 'Delete';

  @override
  String get gecmisFavoriEkle => 'Add to favorites';

  @override
  String get gecmisFavoriCikar => 'Remove from favorites';

  @override
  String get savasHazirlikBaslik => 'Battle';

  @override
  String get savasHazirlikIkiKurban => 'Pick two targets';

  @override
  String get savasHazirlikAltYazi => 'AI will roast both and declare a winner.';

  @override
  String get savasHazirlikBaslat => 'Start Battle';

  @override
  String get savasHazirlikHakemSec => 'Choose the judge';

  @override
  String get savasHazirlikHakemStili => 'Judge Style';

  @override
  String get savasHazirlikHakemAciklama => 'Who should run this battle? (e.g. \'An elite fashion critic\', \'A street-style tough guy\')';

  @override
  String get savasHazirlikHakemHint => 'Describe your judge…';

  @override
  String get savasHazirlikBaslatButon => 'Start';

  @override
  String savasHazirlikKurbanEtiket(int index) {
    return 'Target $index';
  }

  @override
  String get savasHazirlikFotoEkle => 'Add photo';

  @override
  String get savasHazirlikIkiFotoGerekli => 'Both photos are required to start';

  @override
  String get ayarlarBaslik => 'Settings';

  @override
  String get ayarlarDilSecimiBaslik => 'Language / Dil Seçimi';

  @override
  String get ayarlarTurkce => 'Turkish';

  @override
  String get ayarlarIngilizce => 'English';

  @override
  String get ayarlarVeriSifirlaBaslik => 'Reset all data';

  @override
  String get ayarlarVeriSifirlaAciklama => 'All your history, favorites and stats will be permanently deleted. This can\'t be undone.';

  @override
  String get ayarlarVazgec => 'Cancel';

  @override
  String get ayarlarEvetSil => 'Yes, Delete';

  @override
  String get ayarlarVerilerTemizlendi => 'All data cleared.';

  @override
  String get ayarlarGorunum => 'Appearance';

  @override
  String get ayarlarTema => 'Theme';

  @override
  String get ayarlarTemaSistem => 'System';

  @override
  String get ayarlarTemaKaranlik => 'Dark';

  @override
  String get ayarlarTemaAydinlik => 'Light';

  @override
  String get ayarlarDil => 'Language';

  @override
  String get ayarlarTercihler => 'Preferences';

  @override
  String get ayarlarBildirimler => 'Notifications';

  @override
  String get ayarlarTitresim => 'Vibration & haptics';

  @override
  String get ayarlarSimulasyonAlt => 'Sample responses instead of real AI';

  @override
  String get ayarlarHakkinda => 'About';

  @override
  String get ayarlarGizlilik => 'Privacy Policy';

  @override
  String get ayarlarSurum => 'Version';

  @override
  String get ayarlarUygulamayiPaylas => 'Tell your friends';

  @override
  String get ayarlarUygulamayiPaylasAlt => 'Share Kapak Olsun';

  @override
  String get ayarlarPaylasMesaji => 'AI just roasted me hard 😂 Try it yourself: Kapak Olsun #KapakOlsun';

  @override
  String get ayarlarVeriGuvenlik => 'Data & security';

  @override
  String get ayarlarSifirlaAlt => 'Permanently deletes history and stats';

  @override
  String get kaynakBaslik => 'Where\'s the photo from?';

  @override
  String get kaynakAciklama => 'Photos with a clearly visible face work best.';

  @override
  String get kaynakKamera => 'Camera';

  @override
  String get kaynakGaleri => 'Gallery';

  @override
  String get simulasyonBanner => 'Simulation mode · sample responses';

  @override
  String get navAnaSayfa => 'Home';

  @override
  String get navVitrin => 'Showcase';

  @override
  String get navGecmis => 'History';
}
