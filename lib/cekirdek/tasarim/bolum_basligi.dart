import 'package:flutter/material.dart';
import '../sabitler/renkler.dart';
import 'metin_yardimcisi.dart';
import 'tokenlar.dart';

/// Bölüm başlığı: küçük, büyük harfli etiket + isteğe bağlı sağ aksiyon.
class BolumBasligi extends StatelessWidget {
  final String baslik;
  final Widget? sag;
  final Color? renk;
  final EdgeInsetsGeometry padding;

  const BolumBasligi(
    this.baslik, {
    super.key,
    this.sag,
    this.renk,
    this.padding = const EdgeInsets.only(bottom: AppSpacing.sm),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Text(
              baslik.buyukHarf(context),
              style: TextStyle(
                color: renk ?? context.metinIkincil,
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
              ),
            ),
          ),
          if (sag != null) sag!,
        ],
      ),
    );
  }
}

/// [BolumBasligi] yanında kullanılan kompakt metin aksiyonu
/// ("Tümünü gör", "Rastgele" gibi). Küçük büyük-harf etiketle orantılı durur.
class BaslikAksiyonu extends StatelessWidget {
  final String metin;
  final VoidCallback onTap;
  final IconData? ikon;

  const BaslikAksiyonu({
    super.key,
    required this.metin,
    required this.onTap,
    this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    final renk =
        context.karanlikMi
            ? UygulamaRenkleri.anaRenkAcik
            : UygulamaRenkleri.anaRenk;
    final stil = TextButton.styleFrom(
      foregroundColor: renk,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs + 2),
      minimumSize: const Size(0, 36),
      textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.tamRadius),
    );
    if (ikon == null) {
      return TextButton(style: stil, onPressed: onTap, child: Text(metin));
    }
    return TextButton.icon(
      style: stil,
      onPressed: onTap,
      icon: Icon(ikon, size: 16),
      label: Text(metin),
    );
  }
}

/// Sekme sayfalarının üst kısmındaki büyük başlık.
class SayfaBasligi extends StatelessWidget {
  final String baslik;
  final String? altBaslik;
  final List<Widget> aksiyonlar;

  const SayfaBasligi({
    super.key,
    required this.baslik,
    this.altBaslik,
    this.aksiyonlar = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg - 4,
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  baslik,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (altBaslik != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    altBaslik!,
                    style: TextStyle(
                      color: context.metinIkincil,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
          ...aksiyonlar,
        ],
      ),
    );
  }
}

/// Yuvarlak, yüzey renkli ikon butonu (başlık aksiyonları için).
class YuvarlakIkonButon extends StatelessWidget {
  final IconData ikon;
  final VoidCallback? onTap;
  final String? ipucu;
  final Color? renk;

  const YuvarlakIkonButon({
    super.key,
    required this.ikon,
    this.onTap,
    this.ipucu,
    this.renk,
  });

  @override
  Widget build(BuildContext context) {
    final buton = Material(
      color: context.yuzeyRengi,
      shape: CircleBorder(side: BorderSide(color: context.cizgiRengi)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(ikon, size: 21, color: renk ?? context.metinBirincil),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.xs),
      child: ipucu == null ? buton : Tooltip(message: ipucu!, child: buton),
    );
  }
}

/// Küçük renkli etiket (rozet).
class Rozet extends StatelessWidget {
  final String metin;
  final Color renk;
  final IconData? ikon;

  const Rozet({super.key, required this.metin, required this.renk, this.ikon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: renk.withValues(alpha: 0.14),
        borderRadius: AppRadius.tamRadius,
        border: Border.all(color: renk.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: 13, color: renk),
            const SizedBox(width: 4),
          ],
          Text(
            metin,
            style: TextStyle(
              color: renk,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

/// Karakter avatarı: renkli yumuşak daire içinde ikon.
class KarakterAvatar extends StatelessWidget {
  final IconData ikon;
  final Color renk;
  final double boyut;

  const KarakterAvatar({
    super.key,
    required this.ikon,
    required this.renk,
    this.boyut = 40,
  });

  @override
  Widget build(BuildContext context) {
    final etkinRenk =
        renk == Colors.white && !context.karanlikMi
            ? UygulamaRenkleri.anaRenk
            : renk;
    return Container(
      width: boyut,
      height: boyut,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            etkinRenk.withValues(alpha: 0.28),
            etkinRenk.withValues(alpha: 0.10),
          ],
        ),
        border: Border.all(color: etkinRenk.withValues(alpha: 0.35)),
      ),
      child: Icon(ikon, color: etkinRenk, size: boyut * 0.5),
    );
  }
}
