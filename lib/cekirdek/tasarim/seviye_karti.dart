import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../sabitler/renkler.dart';
import '../servisler/istatistik_servisi.dart';
import '../servisler/servis_kayit.dart';
import 'cam_kart_v2.dart';
import 'tokenlar.dart';

/// Seviye indeksine karşılık gelen yerelleştirilmiş unvan.
String unvanMetni(AppLocalizations l10n, int seviye) {
  switch (seviye) {
    case 0:
      return l10n.unvan0;
    case 1:
      return l10n.unvan1;
    case 2:
      return l10n.unvan2;
    case 3:
      return l10n.unvan3;
    case 4:
      return l10n.unvan4;
    default:
      return l10n.unvan5;
  }
}

/// Kullanıcının unvanı, seviye ilerlemesi, toplam kapak sayısı ve günlük
/// hakkını gösteren profil kartı. İstatistikler değiştikçe kendini yeniler.
class SeviyeKarti extends StatelessWidget {
  final bool kompakt;

  const SeviyeKarti({super.key, this.kompakt = false});

  @override
  Widget build(BuildContext context) {
    final stats = servisBulucu<IstatistikServisi>();
    return ValueListenableBuilder<int>(
      valueListenable: stats.degisiklik,
      builder: (context, _, __) => _icerik(context, stats),
    );
  }

  Widget _icerik(BuildContext context, IstatistikServisi stats) {
    final l10n = AppLocalizations.of(context)!;
    final seviye = stats.seviye;
    final ilerleme = stats.seviyeIlerleme;

    return CamKartV2(
      padding: const EdgeInsets.all(AppSpacing.md + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _SeviyeRozeti(seviye: seviye, ilerleme: ilerleme),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      unvanMetni(l10n, seviye),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      stats.maksimumSeviyede
                          ? l10n.seviyeMaksimum
                          : l10n.seviyeSonrakiSeviye(
                            stats.sonrakiSeviyeyeKalan,
                          ),
                      style: TextStyle(
                        color: context.metinIkincil,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _IlerlemeCubugu(deger: ilerleme),
          if (!kompakt) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _Metrik(
                    ikon: Icons.local_fire_department_rounded,
                    renk: UygulamaRenkleri.neonTuruncu,
                    deger: '${stats.toplamRoast}',
                    etiket: l10n.seviyeToplamKapak,
                  ),
                ),
                _Ayrac(),
                Expanded(
                  child: _Metrik(
                    ikon: Icons.bolt_rounded,
                    renk: UygulamaRenkleri.anaRenkAcik,
                    deger: '${stats.savagePuan}',
                    etiket: l10n.seviyePuan,
                  ),
                ),
                _Ayrac(),
                Expanded(child: _GunlukHak(stats: stats)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SeviyeRozeti extends StatelessWidget {
  final int seviye;
  final double ilerleme;
  const _SeviyeRozeti({required this.seviye, required this.ilerleme});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: ilerleme,
              strokeWidth: 2.5,
              color: UygulamaRenkleri.vurguRenk,
              backgroundColor: context.yuzeyAcikRengi,
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: UygulamaRenkleri.markaGradyan,
            ),
          ),
          Text(
            '${seviye + 1}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _IlerlemeCubugu extends StatelessWidget {
  final double deger;
  const _IlerlemeCubugu({required this.deger});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        color: context.yuzeyAcikRengi,
        borderRadius: AppRadius.tamRadius,
      ),
      child: LayoutBuilder(
        builder:
            (context, c) => Align(
              alignment: Alignment.centerLeft,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: deger),
                duration: AppMotion.cokYavas,
                curve: AppMotion.standart,
                builder:
                    (context, v, _) => Container(
                      width: (c.maxWidth * v).clamp(8.0, c.maxWidth),
                      decoration: BoxDecoration(
                        borderRadius: AppRadius.tamRadius,
                        gradient: UygulamaRenkleri.anaGradyan,
                        boxShadow: [
                          BoxShadow(
                            color: UygulamaRenkleri.anaRenk.withValues(
                              alpha: 0.45,
                            ),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
              ),
            ),
      ),
    );
  }
}

class _Metrik extends StatelessWidget {
  final IconData ikon;
  final Color renk;
  final String deger;
  final String etiket;

  const _Metrik({
    required this.ikon,
    required this.renk,
    required this.deger,
    required this.etiket,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 16, color: renk),
            const SizedBox(width: 4),
            Text(
              deger,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          etiket,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: context.metinIkincil, fontSize: 11.5),
        ),
      ],
    );
  }
}

class _GunlukHak extends StatelessWidget {
  final IstatistikServisi stats;
  const _GunlukHak({required this.stats});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final kalan = stats.kalanHak;
    final renk =
        kalan == 0
            ? UygulamaRenkleri.hata
            : kalan <= 1
            ? UygulamaRenkleri.uyari
            : UygulamaRenkleri.vurguRenk;

    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(IstatistikServisi.gunlukLimit, (i) {
            final dolu = i < kalan;
            return Container(
              width: 7,
              height: 14,
              margin: const EdgeInsets.symmetric(horizontal: 1.5, vertical: 4),
              decoration: BoxDecoration(
                color: dolu ? renk : context.yuzeyAcikRengi,
                borderRadius: AppRadius.tamRadius,
              ),
            );
          }),
        ),
        const SizedBox(height: 2),
        Text(
          stats.gunlukLimitDolduMu
              ? l10n.seviyeYenilenme(stats.yenilenmeyeKalanYazi)
              : '${l10n.anaKalanHak} $kalan/${IstatistikServisi.gunlukLimit}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: context.metinIkincil, fontSize: 11.5),
        ),
      ],
    );
  }
}

class _Ayrac extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 32, color: context.cizgiRengi);
  }
}
