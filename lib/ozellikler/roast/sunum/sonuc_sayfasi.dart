import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import '../../../cekirdek/sabitler/metinler.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/tasarim/app_buton.dart';
import '../../../cekirdek/tasarim/arka_plan.dart';
import '../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../cekirdek/tasarim/cam_kart_v2.dart';
import '../../../cekirdek/tasarim/durum_banner.dart';
import '../../../cekirdek/tasarim/haptik.dart';
import '../../../cekirdek/tasarim/metin_yardimcisi.dart';
import '../../../cekirdek/tasarim/simulasyon_banner.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../../vitrin/is_mantigi/vitrin_cubiti.dart';
import '../../vitrin/is_mantigi/vitrin_durum.dart';
import '../is_mantigi/roast_cubiti.dart';
import '../veri/roast_model.dart';
import 'bilesenler/paylasim_karti.dart';
import 'bilesenler/vitrin_paylasim_dialogu.dart';

class SonucSayfasi extends StatefulWidget {
  static const String farkliKarakterAksiyonu = 'farkli_karakter_sec';
  static const String ayniFotografFarkliKarakterAksiyonu =
      'ayni_fotograf_farkli_karakter';

  final RoastModel roast;
  final File fotograf;

  const SonucSayfasi({super.key, required this.roast, required this.fotograf});

  @override
  State<SonucSayfasi> createState() => _SonucSayfasiState();
}

class _SonucSayfasiState extends State<SonucSayfasi> {
  final ScreenshotController screenshotController = ScreenshotController();
  bool _paylasiliyor = false;
  bool _vitrineGonderiliyor = false;
  bool _vitrineGonderildi = false;
  String _vitrinMesaj = '';

  @override
  void initState() {
    super.initState();
    Haptik.heavyImpact();
  }

  void _kapat([String? sonuc]) {
    Haptik.lightImpact();
    context.read<RoastCubiti>().sifirla();
    Navigator.of(context).pop(sonuc);
  }

  Future<void> _kopyala() async {
    await Clipboard.setData(ClipboardData(text: widget.roast.metin));
    Haptik.selectionClick();
    if (!mounted) return;
    DurumBanner.goster(
      context,
      mesaj: AppLocalizations.of(context)!.sonucKopyalandi,
      tip: DurumBannerTip.basari,
    );
  }

  Future<void> _vitrineGonder() async {
    final l10n = AppLocalizations.of(context)!;
    final paylasanAd = await vitrinPaylasimDialoguGoster(
      context,
      aciklama: l10n.sonucVitrineGonderAciklamaTekli,
    );
    if (paylasanAd == null || !mounted) return;
    unawaited(
      context.read<VitrinCubiti>().paylasTekli(
        roast: widget.roast,
        fotograf: widget.fotograf,
        paylasanAdi: paylasanAd,
      ),
    );
  }

  Future<void> _paylas() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _paylasiliyor = true);
    Haptik.mediumImpact();

    try {
      final image = await screenshotController.captureFromWidget(
        MediaQuery(
          data: const MediaQueryData(),
          child: Material(
            child: PaylasimKarti(
              roast: widget.roast,
              fotograf: widget.fotograf,
            ),
          ),
        ),
        delay: const Duration(milliseconds: 200),
        context: context,
      );

      final directory = await getTemporaryDirectory();
      final imagePath =
          await File(
            '${directory.path}/roast_paylasim_${DateTime.now().millisecondsSinceEpoch}.png',
          ).create();
      await imagePath.writeAsBytes(image);

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(imagePath.path)],
          text:
              "🔥 ${widget.roast.karakter} beni fena haşladı! Sen de dene. #KapakOlsun #RoastBattle",
        ),
      );
    } catch (e) {
      if (mounted) {
        DurumBanner.goster(
          context,
          mesaj: l10n.sonucPaylasHata(e.toString()),
          tip: DurumBannerTip.hata,
        );
      }
    } finally {
      if (mounted) setState(() => _paylasiliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final roast = widget.roast;
    final renk = UygulamaMetinleri.karakterRengi(roast.karakter);
    final ovgu = roast.mod == UygulamaMetinleri.modOvgulu;

    return BlocListener<VitrinCubiti, VitrinDurum>(
      listener: (context, state) {
        if (state is VitrinPaylasiliyor) {
          setState(() {
            _vitrineGonderiliyor = true;
            _vitrinMesaj = state.mesaj;
          });
        } else if (state is VitrinPaylasimBasarili) {
          setState(() {
            _vitrineGonderiliyor = false;
            _vitrineGonderildi = true;
            _vitrinMesaj = '';
          });
          DurumBanner.goster(
            context,
            mesaj: l10n.sonucVitrineEklendi,
            tip: DurumBannerTip.basari,
          );
        } else if (state is VitrinHata) {
          setState(() {
            _vitrineGonderiliyor = false;
            _vitrinMesaj = '';
          });
          DurumBanner.goster(
            context,
            mesaj: state.mesaj,
            tip: DurumBannerTip.hata,
          );
        }
      },
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _kapat();
        },
        child: Scaffold(
          body: AuroraArkaPlan(
            ustRenk: ovgu ? UygulamaRenkleri.vurguRenk : UygulamaRenkleri.anaRenk,
            child: SafeArea(
              child: Column(
                children: [
                  const SimulasyonBanner(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.xs,
                      AppSpacing.xs,
                      AppSpacing.md,
                      0,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: MaterialLocalizations.of(
                            context,
                          ).closeButtonTooltip,
                          icon: const Icon(Icons.close_rounded),
                          onPressed: _kapat,
                        ),
                        const Spacer(),
                        YuvarlakIkonButon(
                          ikon: Icons.copy_rounded,
                          ipucu: l10n.gecmisKopyala,
                          onTap: _kopyala,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg - 4,
                        AppSpacing.xs,
                        AppSpacing.lg - 4,
                        AppSpacing.xl,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _FotografKarti(
                            fotograf: widget.fotograf,
                            karakter: roast.karakter,
                            renk: renk,
                            mod: roast.mod,
                            ovgu: ovgu,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          _AlintiKarti(metin: roast.metin, ovgu: ovgu),
                          const SizedBox(height: AppSpacing.lg),
                          AppButon(
                            metin:
                                _paylasiliyor
                                    ? l10n.hazirlaniyor
                                    : l10n.sonucPaylasButon,
                            ikon: Icons.ios_share_rounded,
                            yukleniyor: _paylasiliyor,
                            onTap: _paylas,
                          ).animate().fadeIn(delay: 500.ms),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: AppButon(
                                  metin:
                                      _vitrineGonderiliyor
                                          ? _vitrinMesaj
                                          : l10n.sonucVitrineGonderGlobal,
                                  ikon:
                                      _vitrineGonderildi
                                          ? Icons.check_rounded
                                          : Icons.emoji_events_outlined,
                                  yukleniyor: _vitrineGonderiliyor,
                                  stil: AppButonStil.ikincil,
                                  onTap:
                                      _vitrineGonderildi ? null : _vitrineGonder,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: AppButon(
                                  metin: l10n.sonucTekrar,
                                  ikon: Icons.add_a_photo_outlined,
                                  stil: AppButonStil.ikincil,
                                  onTap: () => _kapat(),
                                ),
                              ),
                            ],
                          ).animate().fadeIn(delay: 600.ms),
                          const SizedBox(height: AppSpacing.md),
                          _AksiyonSatiri(
                            ikon: Icons.swap_horiz_rounded,
                            metin: l10n.sonucAyniFotoFarkliKarakter,
                            onTap:
                                () => _kapat(
                                  SonucSayfasi.ayniFotografFarkliKarakterAksiyonu,
                                ),
                          ),
                          _AksiyonSatiri(
                            ikon: Icons.groups_2_outlined,
                            metin: l10n.sonucFarkliKarakterSec,
                            onTap:
                                () => _kapat(SonucSayfasi.farkliKarakterAksiyonu),
                          ),
                        ],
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

class _FotografKarti extends StatelessWidget {
  final File fotograf;
  final String karakter;
  final Color renk;
  final String mod;
  final bool ovgu;

  const _FotografKarti({
    required this.fotograf,
    required this.karakter,
    required this.renk,
    required this.mod,
    required this.ovgu,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 340,
      decoration: BoxDecoration(
        borderRadius: AppRadius.xlRadius,
        boxShadow: AppShadow.parilti(
          ovgu ? UygulamaRenkleri.vurguRenk : UygulamaRenkleri.anaRenk,
        ),
      ),
      child: ClipRRect(
        borderRadius: AppRadius.xlRadius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.file(fotograf, fit: BoxFit.cover, cacheHeight: 900),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.45, 1],
                  colors: [Colors.transparent, Color(0xE6000000)],
                ),
              ),
            ),
            Positioned(
              left: AppSpacing.md,
              right: AppSpacing.md,
              bottom: AppSpacing.md,
              child: Row(
                children: [
                  KarakterAvatar(
                    ikon: UygulamaMetinleri.karakterIkonu(karakter),
                    renk: renk,
                    boyut: 44,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          karakter,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: Colors.white, fontSize: 20),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          mod,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.75),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).scale(
      begin: const Offset(0.96, 0.96),
      curve: AppMotion.standart,
    );
  }
}

class _AlintiKarti extends StatelessWidget {
  final String metin;
  final bool ovgu;
  const _AlintiKarti({required this.metin, required this.ovgu});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final renk = ovgu ? UygulamaRenkleri.vurguRenk : UygulamaRenkleri.anaRenkAcik;
    return CamKartV2(
      padding: const EdgeInsets.all(AppSpacing.lg - 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.format_quote_rounded, color: renk, size: 22),
              const SizedBox(width: 6),
              Text(
                l10n.sonucHakemKarari.buyukHarf(context),
                style: TextStyle(
                  color: renk,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          SelectableText(
            metin,
            style: const TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w500,
              height: 1.55,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.06);
  }
}

class _AksiyonSatiri extends StatelessWidget {
  final IconData ikon;
  final String metin;
  final VoidCallback onTap;

  const _AksiyonSatiri({
    required this.ikon,
    required this.metin,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      dense: true,
      leading: Icon(ikon, size: 22),
      title: Text(metin),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: context.metinUcuncul,
      ),
    );
  }
}
