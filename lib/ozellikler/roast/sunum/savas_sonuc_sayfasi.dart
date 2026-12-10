import 'dart:async';
import 'dart:io';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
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
import '../is_mantigi/savas_cubiti.dart';
import '../veri/savas_model.dart';
import 'bilesenler/savas_paylasim_karti.dart';
import 'bilesenler/vitrin_paylasim_dialogu.dart';

const Color _renk1 = UygulamaRenkleri.neonMavi;
const Color _renk2 = UygulamaRenkleri.neonPembe;

class SavasSonucSayfasi extends StatefulWidget {
  final SavasModel savas;
  final File fotograf1;
  final File fotograf2;

  const SavasSonucSayfasi({
    super.key,
    required this.savas,
    required this.fotograf1,
    required this.fotograf2,
  });

  @override
  State<SavasSonucSayfasi> createState() => _SavasSonucSayfasiState();
}

class _SavasSonucSayfasiState extends State<SavasSonucSayfasi> {
  final ScreenshotController screenshotController = ScreenshotController();
  late final ConfettiController _confettiController;
  bool _paylasiliyor = false;
  bool _vitrineGonderiliyor = false;
  bool _vitrineGonderildi = false;
  String _vitrinMesaj = '';

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
    _confettiController.play();
    Haptik.heavyImpact();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _paylas() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _paylasiliyor = true);
    try {
      final image = await screenshotController.captureFromWidget(
        MediaQuery(
          data: const MediaQueryData(),
          child: Material(
            child: SavasPaylasimKarti(
              savas: widget.savas,
              fotograf1: widget.fotograf1,
              fotograf2: widget.fotograf2,
            ),
          ),
        ),
        delay: const Duration(milliseconds: 200),
        context: context,
      );

      final directory = await getTemporaryDirectory();
      final path =
          '${directory.path}/battle_sonuc_${DateTime.now().millisecondsSinceEpoch}.png';
      final file = File(path);
      await file.writeAsBytes(image);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(path)], text: l10n.paylasMesaj),
      );
    } catch (e) {
      if (mounted) {
        DurumBanner.goster(
          context,
          mesaj: l10n.sonucPaylasHataKisa(e.toString()),
          tip: DurumBannerTip.hata,
        );
      }
    } finally {
      if (mounted) setState(() => _paylasiliyor = false);
    }
  }

  Future<void> _vitrineGonder() async {
    final l10n = AppLocalizations.of(context)!;
    final paylasanAd = await vitrinPaylasimDialoguGoster(
      context,
      aciklama: l10n.sonucVitrineGonderAciklamaSavas,
    );
    if (paylasanAd == null || !mounted) return;
    unawaited(
      context.read<VitrinCubiti>().paylas(
        savas: widget.savas,
        fotograf1: widget.fotograf1,
        fotograf2: widget.fotograf2,
        paylasanAdi: paylasanAd,
      ),
    );
  }

  void _kapat() {
    context.read<SavasCubiti>().sifirla();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final kazanan = widget.savas.kazananIndeksi;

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
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: _kapat,
          ),
          title: Text(l10n.savasArena),
        ),
        body: AuroraArkaPlan(
          ustRenk: kazanan == 1 ? _renk1 : _renk2,
          altRenk: UygulamaRenkleri.altin,
          child: Stack(
            children: [
              SafeArea(
                child: Column(
                  children: [
                    const SimulasyonBanner(),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg - 4,
                          AppSpacing.md,
                          AppSpacing.lg - 4,
                          AppSpacing.xl,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Rozet(
                                metin:
                                    '${l10n.hakem}: ${widget.savas.karakter}',
                                renk: UygulamaRenkleri.anaRenkAcik,
                                ikon: Icons.gavel_rounded,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg - 4),
                            SizedBox(
                              height: 230,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _SavasciGorsel(
                                          foto: widget.fotograf1,
                                          kazandi: kazanan == 1,
                                          renk: _renk1,
                                          etiket: l10n.savasYarismaciNo(1),
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.md),
                                      Expanded(
                                        child: _SavasciGorsel(
                                          foto: widget.fotograf2,
                                          kazandi: kazanan == 2,
                                          renk: _renk2,
                                          etiket: l10n.savasYarismaciNo(2),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    width: 44,
                                    height: 44,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: context.yuzeyRengi,
                                      border: Border.all(
                                        color: context.cizgiRengi,
                                      ),
                                    ),
                                    child: const Text(
                                      'VS',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ).animate().fadeIn().scale(
                              begin: const Offset(0.95, 0.95),
                              duration: 500.ms,
                              curve: AppMotion.standart,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            _HakemRaporu(savas: widget.savas),
                            const SizedBox(height: AppSpacing.md),
                            _SkorKarti(savas: widget.savas),
                            const SizedBox(height: AppSpacing.md),
                            _RoastDetay(
                              roast: widget.savas.birinciRoast,
                              etiket: l10n.savasYarismaciNo(1),
                              renk: _renk1,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            _RoastDetay(
                              roast: widget.savas.ikinciRoast,
                              etiket: l10n.savasYarismaciNo(2),
                              renk: _renk2,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppButon(
                              metin:
                                  _paylasiliyor
                                      ? l10n.hazirlaniyor
                                      : l10n.savasSonucPaylasButon,
                              ikon: Icons.ios_share_rounded,
                              yukleniyor: _paylasiliyor,
                              onTap: _paylas,
                            ),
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
                                        _vitrineGonderildi
                                            ? null
                                            : _vitrineGonder,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: AppButon(
                                    metin: l10n.savasSonucYeniSavas,
                                    stil: AppButonStil.ikincil,
                                    ikon: Icons.refresh_rounded,
                                    onTap: () {
                                      context.read<SavasCubiti>().sifirla();
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirectionality: BlastDirectionality.explosive,
                  shouldLoop: false,
                  numberOfParticles: 18,
                  colors: const [
                    UygulamaRenkleri.anaRenk,
                    _renk1,
                    _renk2,
                    UygulamaRenkleri.altin,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavasciGorsel extends StatelessWidget {
  final File foto;
  final bool kazandi;
  final Color renk;
  final String etiket;

  const _SavasciGorsel({
    required this.foto,
    required this.kazandi,
    required this.renk,
    required this.etiket,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.xlRadius,
        border: Border.all(
          color: kazandi ? UygulamaRenkleri.altin : context.cizgiRengi,
          width: kazandi ? 2.5 : 1,
        ),
        boxShadow:
            kazandi ? AppShadow.parilti(UygulamaRenkleri.altin, guc: 0.8) : null,
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.xl - 2)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColorFiltered(
              colorFilter:
                  kazandi
                      ? const ColorFilter.mode(
                        Colors.transparent,
                        BlendMode.dst,
                      )
                      : const ColorFilter.matrix(<double>[
                        0.33, 0.33, 0.33, 0, 0, //
                        0.33, 0.33, 0.33, 0, 0, //
                        0.33, 0.33, 0.33, 0, 0, //
                        0, 0, 0, 1, 0,
                      ]),
              child: Image.file(foto, fit: BoxFit.cover, cacheWidth: 600),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.55, 1],
                  colors: [Colors.transparent, Color(0xCC000000)],
                ),
              ),
            ),
            Positioned(
              left: AppSpacing.sm,
              bottom: AppSpacing.sm,
              right: AppSpacing.sm,
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: renk,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      etiket,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (kazandi)
              Positioned(
                top: AppSpacing.sm,
                left: AppSpacing.sm,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: UygulamaRenkleri.altin,
                    borderRadius: AppRadius.tamRadius,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.emoji_events_rounded,
                        size: 14,
                        color: Colors.black,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.kazanan,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ).animate(delay: 500.ms).fadeIn().scale(curve: AppMotion.bouncy),
              ),
          ],
        ),
      ),
    );
  }
}

class _HakemRaporu extends StatelessWidget {
  final SavasModel savas;
  const _HakemRaporu({required this.savas});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CamKartV2(
      aktif: true,
      vurgu: UygulamaRenkleri.altin,
      padding: const EdgeInsets.all(AppSpacing.lg - 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              KarakterAvatar(
                ikon: UygulamaMetinleri.karakterIkonu(savas.karakter),
                renk: UygulamaMetinleri.karakterRengi(savas.karakter),
                boyut: 32,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                l10n.savasResmiKarar.buyukHarf(context),
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.3,
                  fontSize: 11.5,
                  color: UygulamaRenkleri.altin,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            savas.kazanmaNedeni,
            style: const TextStyle(
              fontSize: 16,
              height: 1.55,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms, duration: AppMotion.yavas);
  }
}

class _SkorKarti extends StatelessWidget {
  final SavasModel savas;
  const _SkorKarti({required this.savas});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final toplam1 = savas.puanlar.values.fold<int>(0, (a, p) => a + p[0]);
    final toplam2 = savas.puanlar.values.fold<int>(0, (a, p) => a + p[1]);

    return CamKartV2(
      padding: const EdgeInsets.all(AppSpacing.lg - 4),
      child: Column(
        children: [
          Row(
            children: [
              _ToplamPuan(puan: toplam1, renk: _renk1),
              Expanded(
                child: Text(
                  l10n.savasSkorTablosu.buyukHarf(context),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                    fontSize: 11.5,
                    color: context.metinIkincil,
                  ),
                ),
              ),
              _ToplamPuan(puan: toplam2, renk: _renk2),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...savas.puanlar.entries.map(
            (e) => _SkorSatiri(etiket: e.key, puanlar: e.value),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 550.ms);
  }
}

class _ToplamPuan extends StatelessWidget {
  final int puan;
  final Color renk;
  const _ToplamPuan({required this.puan, required this.renk});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: puan),
      duration: const Duration(milliseconds: 1200),
      curve: AppMotion.standart,
      builder:
          (context, v, _) => Text(
            '$v',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(color: renk),
          ),
    );
  }
}

class _SkorSatiri extends StatelessWidget {
  final String etiket;
  final List<int> puanlar;

  const _SkorSatiri({required this.etiket, required this.puanlar});

  @override
  Widget build(BuildContext context) {
    final p1 = puanlar.isNotEmpty ? puanlar[0] : 0;
    final p2 = puanlar.length > 1 ? puanlar[1] : 0;

    Widget cubuk(int puan, Color renk, bool sol) {
      final oran = (puan / 100).clamp(0.0, 1.0);
      return Expanded(
        child: Container(
          height: 8,
          decoration: BoxDecoration(
            color: context.yuzeyAcikRengi,
            borderRadius: AppRadius.tamRadius,
          ),
          alignment: sol ? Alignment.centerRight : Alignment.centerLeft,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: oran),
            duration: const Duration(milliseconds: 900),
            curve: AppMotion.standart,
            builder:
                (context, v, _) => FractionallySizedBox(
                  widthFactor: v,
                  child: Container(
                    decoration: BoxDecoration(
                      color: renk.withValues(
                        alpha: puan >= (sol ? p2 : p1) ? 1 : 0.4,
                      ),
                      borderRadius: AppRadius.tamRadius,
                    ),
                  ),
                ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 32,
                child: Text(
                  '$p1',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: p1 >= p2 ? _renk1 : context.metinUcuncul,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  etiket,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: context.metinIkincil,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              SizedBox(
                width: 32,
                child: Text(
                  '$p2',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: p2 >= p1 ? _renk2 : context.metinUcuncul,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              cubuk(p1, _renk1, true),
              const SizedBox(width: 6),
              cubuk(p2, _renk2, false),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoastDetay extends StatelessWidget {
  final String roast;
  final String etiket;
  final Color renk;

  const _RoastDetay({
    required this.roast,
    required this.etiket,
    required this.renk,
  });

  @override
  Widget build(BuildContext context) {
    return CamKartV2(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 3,
            height: 40,
            margin: const EdgeInsets.only(right: AppSpacing.sm, top: 2),
            decoration: BoxDecoration(
              color: renk,
              borderRadius: AppRadius.tamRadius,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  etiket,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: renk,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  roast,
                  style: const TextStyle(fontSize: 14, height: 1.55),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 700.ms);
  }
}
