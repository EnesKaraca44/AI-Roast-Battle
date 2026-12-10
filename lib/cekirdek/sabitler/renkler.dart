import 'package:flutter/material.dart';

/// Uygulamanın renk paleti.
///
/// Marka kimliği uygulama ikonundaki neon beyinden türetilmiştir:
/// mor (birincil) → camgöbeği (vurgu). Diğer renkler yalnızca anlam taşıdığı
/// yerlerde (savaş tarafları, başarı/hata durumları) kullanılmalıdır.
class UygulamaRenkleri {
  // ── Karanlık yüzeyler ───────────────────────────────────────────────
  static const Color arkaPlan = Color(0xFF08080D);
  static const Color yuzey = Color(0xFF111118);
  static const Color yuzeyAcik = Color(0xFF1A1A23);
  static const Color yuzeyUst = Color(0xFF23232E);
  static const Color cizgi = Color(0x17FFFFFF);

  // ── Aydınlık yüzeyler ───────────────────────────────────────────────
  static const Color acikArkaPlan = Color(0xFFF5F5F8);
  static const Color acikYuzey = Color(0xFFFFFFFF);
  static const Color acikYuzeyAcik = Color(0xFFEFEFF4);
  static const Color acikCizgi = Color(0x14000000);

  // ── Marka ───────────────────────────────────────────────────────────
  static const Color anaRenk = Color(0xFF8B5CF6); // Violet
  static const Color anaRenkAcik = Color(0xFFA78BFA);
  static const Color vurguRenk = Color(0xFF22D3EE); // Cyan
  static const Color neonPembe = Color(0xFFEC4899);
  static const Color neonTuruncu = Color(0xFFFB923C);
  static const Color neonMavi = Color(0xFF38BDF8);

  // ── Anlamsal ────────────────────────────────────────────────────────
  static const Color basari = Color(0xFF22C55E);
  static const Color uyari = Color(0xFFF59E0B);
  static const Color hata = Color(0xFFEF4444);
  static const Color altin = Color(0xFFFACC15);

  // ── Metin ───────────────────────────────────────────────────────────
  static const Color metinBirincil = Color(0xFFF4F4F6);
  static const Color metinIkincil = Color(0xFFA1A1AA);
  static const Color metinUcuncul = Color(0xFF71717A);
  static const Color acikMetinBirincil = Color(0xFF18181B);
  static const Color acikMetinIkincil = Color(0xFF52525B);

  // Geriye dönük uyumluluk
  static const Color beyaz = Color(0xFFFFFFFF);
  static const Color gri = metinIkincil;
  static const Color koyuGri = yuzeyUst;

  // Glassmorphism Sabitleri
  static Color camEfekt(Color renk) => renk.withValues(alpha: 0.08);
  static const double camBulaniklik = 12.0;
  static const double camKenarGenislik = 1.0;

  // ── Gradyanlar ──────────────────────────────────────────────────────
  static const LinearGradient anaGradyan = LinearGradient(
    colors: [anaRenk, vurguRenk],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient markaGradyan = LinearGradient(
    colors: [Color(0xFF7C3AED), Color(0xFF8B5CF6), Color(0xFF6366F1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient atesGradyan = LinearGradient(
    colors: [neonPembe, neonTuruncu],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Tema farkındalığı olan kısa yollar: `context.renkler.yuzey` gibi.
extension TemaRenkleri on BuildContext {
  bool get karanlikMi => Theme.of(this).brightness == Brightness.dark;

  Color get yuzeyRengi =>
      karanlikMi ? UygulamaRenkleri.yuzey : UygulamaRenkleri.acikYuzey;
  Color get yuzeyAcikRengi =>
      karanlikMi ? UygulamaRenkleri.yuzeyAcik : UygulamaRenkleri.acikYuzeyAcik;
  Color get cizgiRengi =>
      karanlikMi ? UygulamaRenkleri.cizgi : UygulamaRenkleri.acikCizgi;
  Color get metinBirincil =>
      karanlikMi
          ? UygulamaRenkleri.metinBirincil
          : UygulamaRenkleri.acikMetinBirincil;
  Color get metinIkincil =>
      karanlikMi
          ? UygulamaRenkleri.metinIkincil
          : UygulamaRenkleri.acikMetinIkincil;
  Color get metinUcuncul =>
      karanlikMi ? UygulamaRenkleri.metinUcuncul : const Color(0xFF8E8E96);
}
