import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../cekirdek/sabitler/metinler.dart';
import '../../../../cekirdek/sabitler/renkler.dart';
import '../../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../../cekirdek/tasarim/haptik.dart';
import '../../../../cekirdek/tasarim/tokenlar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../is_mantigi/vitrin_cubiti.dart';
import '../../veri/vitrin_gonderisi_model.dart';

class VitrinKarti extends StatelessWidget {
  final VitrinGonderisiModel gonderi;

  const VitrinKarti({super.key, required this.gonderi});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.yuzeyRengi,
        borderRadius: AppRadius.xlRadius,
        border: Border.all(color: context.cizgiRengi),
        boxShadow: AppShadow.yumusak(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _GonderenBilgisi(gonderi: gonderi),
          if (gonderi.tip == VitrinGonderiTipi.savas)
            _SavasGorunumu(gonderi: gonderi)
          else
            _TekliGorunumu(gonderi: gonderi),
          _TepkiButonlari(gonderi: gonderi),
        ],
      ),
    );
  }
}

class _GonderenBilgisi extends StatelessWidget {
  final VitrinGonderisiModel gonderi;
  const _GonderenBilgisi({required this.gonderi});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final savas = gonderi.tip == VitrinGonderiTipi.savas;
    final karakter =
        (savas ? gonderi.savas?.karakter : gonderi.tekliRoast?.karakter) ?? '';
    final baslik =
        savas ? l10n.vitrinSavasBaslik(karakter) : l10n.vitrinTekliBaslik(karakter);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          KarakterAvatar(
            ikon: UygulamaMetinleri.karakterIkonu(karakter),
            renk: UygulamaMetinleri.karakterRengi(karakter),
            boyut: 40,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gonderi.paylasanAdi,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  baslik,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, color: context.metinIkincil),
                ),
              ],
            ),
          ),
          if (savas)
            const Rozet(
              metin: 'VS',
              renk: UygulamaRenkleri.neonPembe,
              ikon: Icons.flash_on_rounded,
            ),
        ],
      ),
    );
  }
}

class _Gorsel extends StatelessWidget {
  final String url;
  const _Gorsel({required this.url});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      fadeInDuration: AppMotion.normal,
      placeholder: (context, _) => ColoredBox(color: context.yuzeyAcikRengi),
      errorWidget:
          (context, _, __) => ColoredBox(
            color: context.yuzeyAcikRengi,
            child: Icon(
              Icons.broken_image_outlined,
              color: context.metinUcuncul,
            ),
          ),
    );
  }
}

class _TekliGorunumu extends StatelessWidget {
  final VitrinGonderisiModel gonderi;
  const _TekliGorunumu({required this.gonderi});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: ClipRRect(
            borderRadius: AppRadius.lgRadius,
            child: SizedBox(
              height: 260,
              width: double.infinity,
              child: _Gorsel(url: gonderi.thumbnail1Url),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.xs,
          ),
          child: Text(
            gonderi.tekliRoast?.metin ?? '',
            style: const TextStyle(fontSize: 15, height: 1.55),
          ),
        ),
      ],
    );
  }
}

class _SavasGorunumu extends StatelessWidget {
  final VitrinGonderisiModel gonderi;
  const _SavasGorunumu({required this.gonderi});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final kazanan = gonderi.savas?.kazananIndeksi ?? 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: SizedBox(
            height: 210,
            child: Row(
              children: [
                Expanded(
                  child: _SavasFotografi(
                    url: gonderi.thumbnail1Url,
                    kazandi: kazanan == 1,
                    renk: UygulamaRenkleri.neonMavi,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: _SavasFotografi(
                    url: gonderi.thumbnail2Url ?? '',
                    kazandi: kazanan == 2,
                    renk: UygulamaRenkleri.neonPembe,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.xs,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RoastOzet(
                metin: gonderi.savas?.birinciRoast ?? '',
                renk: UygulamaRenkleri.neonMavi,
              ),
              const SizedBox(height: AppSpacing.sm),
              _RoastOzet(
                metin: gonderi.savas?.ikinciRoast ?? '',
                renk: UygulamaRenkleri.neonPembe,
              ),
              const SizedBox(height: AppSpacing.sm),
              Rozet(
                metin:
                    '${l10n.kazanan}: ${l10n.savasYarismaciNo(kazanan)}',
                renk: UygulamaRenkleri.altin,
                ikon: Icons.emoji_events_rounded,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SavasFotografi extends StatelessWidget {
  final String url;
  final bool kazandi;
  final Color renk;
  const _SavasFotografi({
    required this.url,
    required this.kazandi,
    required this.renk,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.lgRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _Gorsel(url: url),
          if (!kazandi)
            ColoredBox(color: Colors.black.withValues(alpha: 0.35)),
          if (kazandi)
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: AppRadius.lgRadius,
                border: Border.all(color: UygulamaRenkleri.altin, width: 2.5),
              ),
            ),
          if (kazandi)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  color: UygulamaRenkleri.altin,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  size: 16,
                  color: Colors.black,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RoastOzet extends StatelessWidget {
  final String metin;
  final Color renk;
  const _RoastOzet({required this.metin, required this.renk});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 3,
          height: 34,
          margin: const EdgeInsets.only(right: AppSpacing.sm, top: 2),
          decoration: BoxDecoration(
            color: renk,
            borderRadius: AppRadius.tamRadius,
          ),
        ),
        Expanded(
          child: Text(
            metin,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: context.metinBirincil.withValues(alpha: 0.85),
            ),
          ),
        ),
      ],
    );
  }
}

class _TepkiButonlari extends StatelessWidget {
  final VitrinGonderisiModel gonderi;
  const _TepkiButonlari({required this.gonderi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          _TepkiButonu(
            gonderiId: gonderi.id,
            tip: 'fire',
            ikon: '🔥',
            sayi: gonderi.tepkiler['fire'] ?? 0,
          ),
          _TepkiButonu(
            gonderiId: gonderi.id,
            tip: 'rip',
            ikon: '💀',
            sayi: gonderi.tepkiler['rip'] ?? 0,
          ),
          _TepkiButonu(
            gonderiId: gonderi.id,
            tip: 'boom',
            ikon: '💥',
            sayi: gonderi.tepkiler['boom'] ?? 0,
          ),
        ],
      ),
    );
  }
}

class _TepkiButonu extends StatelessWidget {
  final String gonderiId;
  final String tip;
  final String ikon;
  final int sayi;

  const _TepkiButonu({
    required this.gonderiId,
    required this.tip,
    required this.ikon,
    required this.sayi,
  });

  @override
  Widget build(BuildContext context) {
    final english = Localizations.localeOf(context).languageCode == 'en';
    final reactionName = switch (tip) {
      'rip' => english ? 'Skull reaction' : 'Kafatası tepkisi',
      'boom' => english ? 'Boom reaction' : 'Patlama tepkisi',
      _ => english ? 'Fire reaction' : 'Ateş tepkisi',
    };

    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.xs),
      child: Tooltip(
        message: '$reactionName · $sayi',
        child: Material(
          color: context.yuzeyAcikRengi,
          shape: const StadiumBorder(),
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: () {
              Haptik.selectionClick();
              context.read<VitrinCubiti>().tepkiVer(gonderiId, tip);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(ikon, style: const TextStyle(fontSize: 15)),
                  const SizedBox(width: 6),
                  AnimatedSwitcher(
                    duration: AppMotion.normal,
                    transitionBuilder:
                        (c, a) => ScaleTransition(scale: a, child: c),
                    child: Text(
                      '$sayi',
                      key: ValueKey(sayi),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: context.metinBirincil,
                      ),
                    ),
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
