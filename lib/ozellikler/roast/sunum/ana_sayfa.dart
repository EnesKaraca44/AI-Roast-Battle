import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../../../cekirdek/is_mantigi/ayarlar_cubiti.dart';
import '../../../cekirdek/sabitler/metinler.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/sabitler/tipler.dart';
import '../../../cekirdek/servisler/gecmis_servisi.dart';
import '../../../cekirdek/servisler/servis_kayit.dart';
import '../../../cekirdek/tasarim/arka_plan.dart';
import '../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../cekirdek/tasarim/cam_kart_v2.dart';
import '../../../cekirdek/tasarim/durum_banner.dart';
import '../../../cekirdek/tasarim/haptik.dart';
import '../../../cekirdek/tasarim/resim_kaynak_secici.dart';
import '../../../cekirdek/tasarim/sayfa_gecisleri.dart';
import '../../../cekirdek/tasarim/seviye_karti.dart';
import '../../../cekirdek/tasarim/simulasyon_banner.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../../kapsayici/sunum/ana_kapsayici_sayfa.dart';
import '../../kapsayici/sunum/ayarlar_sayfasi.dart';
import '../is_mantigi/roast_cubiti.dart';
import '../is_mantigi/roast_durum.dart';
import '../veri/roast_model.dart';
import 'bilesenler/karakter_secici.dart';
import 'savas_hazirlik_sayfasi.dart';
import 'sonuc_sayfasi.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _BaglamSonuc {
  final bool ovgu;
  final bool detayli;
  final String kisi;
  final String ozellik;
  final String sir;
  const _BaglamSonuc({
    required this.ovgu,
    required this.detayli,
    this.kisi = '',
    this.ozellik = '',
    this.sir = '',
  });
}

class _AnaSayfaState extends State<AnaSayfa> {
  String _seciliKarakter = UygulamaMetinleri.karakterHacerTeyze;
  String? _ozelPrompt;
  final ScrollController _karuselKontrol = ScrollController();

  static const double _karuselKartGenislik = 104;

  @override
  void dispose() {
    _karuselKontrol.dispose();
    super.dispose();
  }

  void _karakterSec(String karakter, {bool kaydir = false}) {
    setState(() => _seciliKarakter = karakter);
    if (kaydir && _karuselKontrol.hasClients) {
      final i = UygulamaMetinleri.tumKarakterler.indexOf(karakter);
      if (i < 0) return;
      final hedef = (i * (_karuselKartGenislik + AppSpacing.sm)) - 80;
      _karuselKontrol.animateTo(
        hedef.clamp(0, _karuselKontrol.position.maxScrollExtent),
        duration: AppMotion.yavas,
        curve: AppMotion.standart,
      );
    }
  }

  void _rastgeleKarakter() {
    Haptik.mediumImpact();
    final liste =
        UygulamaMetinleri.tumKarakterler
            .where(
              (k) =>
                  k != UygulamaMetinleri.karakterOzel && k != _seciliKarakter,
            )
            .toList();
    _karakterSec(liste[Random().nextInt(liste.length)], kaydir: true);
  }

  Future<void> _tumKarakterleriGoster() async {
    final secilen = await karakterSeciciGoster(
      context,
      secili: _seciliKarakter,
    );
    if (secilen != null && mounted) _karakterSec(secilen, kaydir: true);
  }

  Future<bool> _ozelKarakterDialogGoster() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: _ozelPrompt);
    final formKey = GlobalKey<FormState>();

    final sonuc = await showDialog<String>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(l10n.anaOzelKarakterBaslik),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.anaOzelKarakterAciklama),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: controller,
                    autofocus: true,
                    maxLines: 3,
                    maxLength: 100,
                    decoration: InputDecoration(
                      hintText: l10n.anaOzelKarakterHint,
                    ),
                    validator:
                        (v) =>
                            (v == null || v.trim().isEmpty)
                                ? l10n.anaOzelKarakterBosHata
                                : null,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.iptal),
              ),
              FilledButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.pop(context, controller.text.trim());
                  }
                },
                child: Text(l10n.tamam),
              ),
            ],
          ),
    );
    if (sonuc == null) return false;
    setState(() => _ozelPrompt = sonuc);
    return true;
  }

  Future<void> _tekliKapakBaslat() async {
    Haptik.mediumImpact();
    if (_seciliKarakter == UygulamaMetinleri.karakterOzel) {
      final tamam = await _ozelKarakterDialogGoster();
      if (!tamam || !mounted) return;
    }
    await _fotografSecimiBaslat();
  }

  Future<void> _fotografSecimiBaslat() async {
    final kaynak = await ResimKaynakSecici.goster(context);
    if (kaynak != null && mounted) {
      await context.read<RoastCubiti>().fotografSec(kaynak: kaynak);
    }
  }

  Future<void> _ayniFotograflaFarkliKarakterleUret({
    required File fotograf,
    required String mod,
  }) async {
    final secilen = await karakterSeciciGoster(
      context,
      secili: _seciliKarakter,
    );
    if (!mounted || secilen == null) return;
    _karakterSec(secilen, kaydir: true);

    if (secilen == UygulamaMetinleri.karakterOzel) {
      final tamam = await _ozelKarakterDialogGoster();
      if (!tamam) return;
    }

    if (!mounted) return;
    DurumBanner.goster(
      context,
      mesaj: AppLocalizations.of(context)!.anaYeniKapakHazirlaniyor,
      tip: DurumBannerTip.bilgi,
    );
    await context.read<RoastCubiti>().roastUret(
      fotograf: fotograf,
      karakter: _seciliKarakter,
      mod: mod,
      ozelPrompt: _ozelPrompt,
    );
  }

  Future<void> _baglamSayfasiGoster(File fotograf) async {
    final sonuc = await showModalBottomSheet<_BaglamSonuc>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _BaglamSayfasi(fotograf: fotograf),
    );
    if (!mounted) return;
    final cubit = context.read<RoastCubiti>();
    if (sonuc == null) {
      cubit.sifirla();
      return;
    }
    await cubit.roastUret(
      fotograf: fotograf,
      karakter: _seciliKarakter,
      mod:
          sonuc.ovgu
              ? UygulamaMetinleri.modOvgulu
              : UygulamaMetinleri.modAcimasiz,
      ozelPrompt: _ozelPrompt,
      kisiYakinligi: sonuc.detayli ? sonuc.kisi : null,
      sinirBozucuOzellik: sonuc.detayli ? sonuc.ozellik : null,
      sir: sonuc.detayli ? sonuc.sir : null,
    );
  }

  Future<void> _durumDinle(BuildContext context, RoastDurum durum) async {
    if (durum is RoastHata) {
      DurumBanner.goster(
        context,
        mesaj: UygulamaMetinleri.hataMesaji(durum.tip, ekMesaj: durum.mesaj),
        tip: DurumBannerTip.hata,
      );
    } else if (durum is RoastFotografSecildi) {
      await _baglamSayfasiGoster(durum.fotograf);
    } else if (durum is RoastBasarili) {
      final sonuc = await Navigator.of(context).push<String>(
        OlcekliGecis(
          sayfa: SonucSayfasi(roast: durum.roast, fotograf: durum.fotograf),
        ),
      );
      if (!mounted) return;
      if (sonuc == SonucSayfasi.farkliKarakterAksiyonu) {
        await _tumKarakterleriGoster();
      } else if (sonuc == SonucSayfasi.ayniFotografFarkliKarakterAksiyonu) {
        await _ayniFotograflaFarkliKarakterleUret(
          fotograf: durum.fotograf,
          mod: durum.roast.mod,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<RoastCubiti, RoastDurum>(
      listener: _durumDinle,
      child: Scaffold(
        body: AuroraArkaPlan(
          child: Column(
            children: [
              const SimulasyonBanner(),
              Expanded(
                child: SafeArea(
                  bottom: false,
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(child: _UstBaslik()),
                      const SliverPadding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg - 4,
                        ),
                        sliver: SliverToBoxAdapter(child: SeviyeKarti()),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg - 4,
                            AppSpacing.xl - 4,
                            AppSpacing.sm,
                            AppSpacing.xs,
                          ),
                          child: BolumBasligi(
                            l10n.anaStiliniSec,
                            padding: EdgeInsets.zero,
                            sag: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                BaslikAksiyonu(
                                  metin: l10n.anaRastgele,
                                  ikon: Icons.casino_outlined,
                                  onTap: _rastgeleKarakter,
                                ),
                                BaslikAksiyonu(
                                  metin: l10n.anaTumunuGor,
                                  onTap: _tumKarakterleriGoster,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 142,
                          // Kenarlarda yumuşak geçiş: kartlar ekran kenarında
                          // aniden kesilmek yerine solarak kaybolur.
                          child: ShaderMask(
                            blendMode: BlendMode.dstIn,
                            shaderCallback:
                                (r) => const LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    Colors.black,
                                    Colors.black,
                                    Colors.transparent,
                                  ],
                                  stops: [0, 0.04, 0.88, 1],
                                ).createShader(r),
                            child: ListView.separated(
                              controller: _karuselKontrol,
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.lg - 4,
                                vertical: AppSpacing.xxs,
                              ),
                              physics: const BouncingScrollPhysics(),
                              itemCount:
                                  UygulamaMetinleri.tumKarakterler.length,
                              separatorBuilder:
                                  (_, __) =>
                                      const SizedBox(width: AppSpacing.sm),
                              itemBuilder: (context, index) {
                                final k =
                                    UygulamaMetinleri.tumKarakterler[index];
                                return KarakterKarti(
                                  isim: k,
                                  genislik: _karuselKartGenislik,
                                  secili: _seciliKarakter == k,
                                  onTap: () {
                                    Haptik.selectionClick();
                                    _karakterSec(k);
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg - 4,
                          AppSpacing.sm,
                          AppSpacing.lg - 4,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: _SeciliHakemKarti(
                            karakter: _seciliKarakter,
                            ozelPrompt: _ozelPrompt,
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg - 4,
                          AppSpacing.xl - 4,
                          AppSpacing.lg - 4,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: BlocBuilder<RoastCubiti, RoastDurum>(
                            builder: (context, durum) {
                              if (durum is RoastYukleniyor) {
                                return _YuklemeAnimasyonu(
                                  karakter: _seciliKarakter,
                                  asama: durum.asama,
                                  kismiMetin: durum.kismiMetin,
                                );
                              }
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  BolumBasligi(l10n.anaNeYapalim),
                                  _AnaModKarti(
                                    baslik: l10n.anaTekliKapakBaslik,
                                    altBaslik: l10n.anaTekliKapakAltBaslik,
                                    ikon: Icons.local_fire_department_rounded,
                                    onTap: _tekliKapakBaslat,
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  _IkincilModKarti(
                                    baslik: l10n.anaBattleModuBaslik,
                                    altBaslik: l10n.anaBattleModuAltBaslik,
                                    ikon: Icons.flash_on_rounded,
                                    renk: UygulamaRenkleri.vurguRenk,
                                    onTap: () {
                                      Haptik.mediumImpact();
                                      Navigator.of(context).push(
                                        KaydirmaliGecis(
                                          sayfa: const SavasHazirlikSayfasi(),
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  const _SimulasyonKarti(),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      const SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.lg - 4,
                          AppSpacing.xl - 4,
                          AppSpacing.lg - 4,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(child: _SonKapaklar()),
                      ),
                      const SliverToBoxAdapter(
                        child: SizedBox(height: AppSpacing.altNavBosluk),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Üst başlık
// ─────────────────────────────────────────────────────────────────────────

class _UstBaslik extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg - 4,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.lg - 4,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: UygulamaRenkleri.anaRenk.withValues(alpha: 0.5),
              ),
              boxShadow: AppShadow.parilti(UygulamaRenkleri.anaRenk, guc: 0.5),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/ikon/app_icon_v3.png',
                fit: BoxFit.cover,
                cacheWidth: 132,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.uygulamaAdi,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.anaSelamlama,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: context.metinIkincil, fontSize: 13),
                ),
              ],
            ),
          ),
          YuvarlakIkonButon(
            ikon: Icons.tune_rounded,
            ipucu: l10n.ayarlarBaslik,
            onTap: () {
              Haptik.lightImpact();
              Navigator.of(
                context,
              ).push(KaydirmaliGecis(sayfa: const AyarlarSayfasi()));
            },
          ),
        ],
      ),
    ).animate().fadeIn(duration: AppMotion.yavas);
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Seçili hakem
// ─────────────────────────────────────────────────────────────────────────

class _SeciliHakemKarti extends StatelessWidget {
  final String karakter;
  final String? ozelPrompt;
  const _SeciliHakemKarti({required this.karakter, this.ozelPrompt});

  @override
  Widget build(BuildContext context) {
    final renk = UygulamaMetinleri.karakterRengi(karakter);
    final ozel = karakter == UygulamaMetinleri.karakterOzel;
    final aciklama =
        ozel && (ozelPrompt?.isNotEmpty ?? false)
            ? ozelPrompt!
            : UygulamaMetinleri.karakterAciklama(karakter);

    return AnimatedSwitcher(
      duration: AppMotion.normal,
      switchInCurve: AppMotion.standart,
      transitionBuilder:
          (child, anim) => FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0, 0.06),
                end: Offset.zero,
              ).animate(anim),
              child: child,
            ),
          ),
      child: Container(
        key: ValueKey('$karakter|$aciklama'),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.yuzeyRengi,
          borderRadius: AppRadius.lgRadius,
          border: Border.all(color: context.cizgiRengi),
        ),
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
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '“$aciklama”',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: context.metinIkincil,
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Mod kartları
// ─────────────────────────────────────────────────────────────────────────

class _AnaModKarti extends StatefulWidget {
  final String baslik;
  final String altBaslik;
  final IconData ikon;
  final VoidCallback onTap;

  const _AnaModKarti({
    required this.baslik,
    required this.altBaslik,
    required this.ikon,
    required this.onTap,
  });

  @override
  State<_AnaModKarti> createState() => _AnaModKartiState();
}

class _AnaModKartiState extends State<_AnaModKarti> {
  bool _basili = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.baslik,
      child: AnimatedScale(
        scale: _basili ? 0.98 : 1,
        duration: AppMotion.hizli,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.xlRadius,
            gradient: UygulamaRenkleri.markaGradyan,
            boxShadow: AppShadow.parilti(UygulamaRenkleri.anaRenk),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: AppRadius.xlRadius,
              onTap: widget.onTap,
              onHighlightChanged: (v) => setState(() => _basili = v),
              child: Stack(
                children: [
                  Positioned(
                    right: -24,
                    top: -24,
                    child: Icon(
                      widget.ikon,
                      size: 140,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg - 4),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: AppRadius.mdRadius,
                          ),
                          child: Icon(
                            widget.ikon,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.baslik,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                widget.altBaslik,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: UygulamaRenkleri.anaRenk,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.08);
  }
}

class _IkincilModKarti extends StatelessWidget {
  final String baslik;
  final String altBaslik;
  final IconData ikon;
  final Color renk;
  final VoidCallback onTap;

  const _IkincilModKarti({
    required this.baslik,
    required this.altBaslik,
    required this.ikon,
    required this.renk,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CamKartV2(
      onTap: onTap,
      kenarYaricap: AppRadius.xl,
      padding: const EdgeInsets.all(AppSpacing.lg - 4),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: renk.withValues(alpha: 0.14),
              borderRadius: AppRadius.mdRadius,
            ),
            child: Icon(ikon, color: renk, size: 28),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  baslik,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 2),
                Text(
                  altBaslik,
                  style: TextStyle(color: context.metinIkincil, fontSize: 13),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: context.metinIkincil),
        ],
      ),
    ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.08);
  }
}

class _SimulasyonKarti extends StatelessWidget {
  const _SimulasyonKarti();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final simulasyon = context.select<AyarlarCubiti, bool>(
      (c) => c.state.simulasyonModu,
    );

    return CamKartV2(
      aktif: simulasyon,
      vurgu: UygulamaRenkleri.uyari,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      onTap: () {
        Haptik.lightImpact();
        context.read<AyarlarCubiti>().simulasyonModuDegistir(!simulasyon);
      },
      child: Row(
        children: [
          Icon(
            Icons.science_outlined,
            size: 20,
            color: simulasyon ? UygulamaRenkleri.uyari : context.metinIkincil,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.anaSimulasyonModu,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                Text(
                  l10n.anaSimulasyonAciklama,
                  style: TextStyle(fontSize: 12, color: context.metinIkincil),
                ),
              ],
            ),
          ),
          Switch(
            value: simulasyon,
            activeTrackColor: UygulamaRenkleri.uyari,
            onChanged: (val) {
              Haptik.lightImpact();
              context.read<AyarlarCubiti>().simulasyonModuDegistir(val);
            },
          ),
        ],
      ),
    ).animate().fadeIn(delay: 350.ms);
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Son kapaklar
// ─────────────────────────────────────────────────────────────────────────

class _SonKapaklar extends StatelessWidget {
  const _SonKapaklar();

  @override
  Widget build(BuildContext context) {
    final servis = servisBulucu<GecmisServisi>();
    return ValueListenableBuilder<Box>(
      valueListenable: servis.dinleyici,
      builder:
          (context, _, __) => FutureBuilder<List<RoastModel>>(
            future: servis.tumGecmis(),
            builder: (context, snap) {
              final liste = snap.data ?? const <RoastModel>[];
              if (liste.isEmpty) return const SizedBox.shrink();
              final l10n = AppLocalizations.of(context)!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BolumBasligi(
                    l10n.anaSonKapaklar,
                    padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
                    sag: BaslikAksiyonu(
                      metin: l10n.anaTumunuGor,
                      onTap: () => AnaKapsayiciSayfa.sekmeyeGit(context, 2),
                    ),
                  ),
                  for (final r in liste.take(3)) ...[
                    _SonKapakSatiri(roast: r),
                    const SizedBox(height: AppSpacing.xs),
                  ],
                ],
              );
            },
          ),
    );
  }
}

class _SonKapakSatiri extends StatelessWidget {
  final RoastModel roast;
  const _SonKapakSatiri({required this.roast});

  @override
  Widget build(BuildContext context) {
    return CamKartV2(
      padding: const EdgeInsets.all(AppSpacing.sm),
      kenarYaricap: AppRadius.md,
      onTap: () => AnaKapsayiciSayfa.sekmeyeGit(context, 2),
      child: Row(
        children: [
          KarakterAvatar(
            ikon: UygulamaMetinleri.karakterIkonu(roast.karakter),
            renk: UygulamaMetinleri.karakterRengi(roast.karakter),
            boyut: 36,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  roast.karakter,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                Text(
                  roast.metin,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: context.metinIkincil, fontSize: 12.5),
                ),
              ],
            ),
          ),
          if (roast.favori)
            const Padding(
              padding: EdgeInsets.only(left: AppSpacing.xs),
              child: Icon(
                Icons.star_rounded,
                size: 18,
                color: UygulamaRenkleri.altin,
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Bağlam alt sayfası
// ─────────────────────────────────────────────────────────────────────────

class _BaglamSayfasi extends StatefulWidget {
  final File fotograf;
  const _BaglamSayfasi({required this.fotograf});

  @override
  State<_BaglamSayfasi> createState() => _BaglamSayfasiState();
}

class _BaglamSayfasiState extends State<_BaglamSayfasi> {
  bool _ovgu = false;
  final _kisi = TextEditingController();
  final _ozellik = TextEditingController();
  final _sir = TextEditingController();

  @override
  void dispose() {
    _kisi.dispose();
    _ozellik.dispose();
    _sir.dispose();
    super.dispose();
  }

  _BaglamSonuc _sonuc({required bool detayli}) => _BaglamSonuc(
    ovgu: _ovgu,
    detayli: detayli,
    kisi: _kisi.text.trim(),
    ozellik: _ozellik.text.trim(),
    sir: _sir.text.trim(),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final renk = _ovgu ? UygulamaRenkleri.vurguRenk : UygulamaRenkleri.anaRenk;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg - 4,
          0,
          AppSpacing.lg - 4,
          AppSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: AppRadius.mdRadius,
                  child: Image.file(
                    widget.fotograf,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    cacheWidth: 192,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _ovgu
                            ? l10n.anaBaglamPozitifVibe
                            : l10n.anaBaglamRoastGuclendir,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _ovgu
                            ? l10n.anaBaglamPozitifAciklama
                            : l10n.anaBaglamRoastAciklama,
                        style: TextStyle(
                          color: context.metinIkincil,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg - 4),
            _ModSecici(
              ovgu: _ovgu,
              onDegis: (v) {
                Haptik.selectionClick();
                setState(() => _ovgu = v);
              },
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _kisi,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: l10n.anaBaglamKisiHint,
                prefixIcon: const Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _ozellik,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText:
                    _ovgu
                        ? l10n.anaBaglamPozitifOzellikHint
                        : l10n.anaBaglamNegatifOzellikHint,
                prefixIcon: Icon(
                  _ovgu
                      ? Icons.favorite_border_rounded
                      : Icons.sentiment_dissatisfied_outlined,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _sir,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                hintText:
                    _ovgu
                        ? l10n.anaBaglamPozitifSirHint
                        : l10n.anaBaglamNegatifSirHint,
                prefixIcon: const Icon(Icons.lock_outline_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.lg - 4),
            _RenkliButon(
              metin: _ovgu ? l10n.anaBaglamYucelt : l10n.anaBaglamKapakla,
              ikon:
                  _ovgu
                      ? Icons.auto_awesome_rounded
                      : Icons.local_fire_department_rounded,
              renk: renk,
              onTap: () => Navigator.pop(context, _sonuc(detayli: true)),
            ),
            const SizedBox(height: AppSpacing.xs),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context, _sonuc(detayli: false)),
                child: Text(
                  l10n.anaBaglamBosver,
                  style: TextStyle(color: context.metinIkincil),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModSecici extends StatelessWidget {
  final bool ovgu;
  final ValueChanged<bool> onDegis;
  const _ModSecici({required this.ovgu, required this.onDegis});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Widget secenek(bool deger, String metin, IconData ikon, Color renk) {
      final aktif = ovgu == deger;
      return Expanded(
        child: GestureDetector(
          onTap: () => onDegis(deger),
          child: AnimatedContainer(
            duration: AppMotion.normal,
            curve: AppMotion.standart,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: aktif ? renk.withValues(alpha: 0.16) : Colors.transparent,
              borderRadius: AppRadius.mdRadius,
              border: Border.all(
                color: aktif ? renk.withValues(alpha: 0.7) : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  ikon,
                  size: 18,
                  color: aktif ? renk : context.metinIkincil,
                ),
                const SizedBox(width: 6),
                Text(
                  metin,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: aktif ? context.metinBirincil : context.metinIkincil,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.yuzeyAcikRengi,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md + 4)),
      ),
      child: Row(
        children: [
          secenek(
            false,
            l10n.anaBaglamKapakla,
            Icons.local_fire_department_rounded,
            UygulamaRenkleri.anaRenkAcik,
          ),
          secenek(
            true,
            l10n.anaBaglamYucelt,
            Icons.auto_awesome_rounded,
            UygulamaRenkleri.vurguRenk,
          ),
        ],
      ),
    );
  }
}

class _RenkliButon extends StatelessWidget {
  final String metin;
  final IconData ikon;
  final Color renk;
  final VoidCallback onTap;

  const _RenkliButon({
    required this.metin,
    required this.ikon,
    required this.renk,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: renk,
          foregroundColor:
              renk == UygulamaRenkleri.vurguRenk
                  ? const Color(0xFF04232A)
                  : Colors.white,
        ),
        onPressed: () {
          Haptik.mediumImpact();
          onTap();
        },
        icon: Icon(ikon),
        label: Text(metin),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Yükleme
// ─────────────────────────────────────────────────────────────────────────

class _YuklemeAnimasyonu extends StatelessWidget {
  final String karakter;
  final RoastAsamasi asama;
  final String? kismiMetin;
  const _YuklemeAnimasyonu({
    required this.karakter,
    required this.asama,
    this.kismiMetin,
  });

  int get _adim {
    switch (asama) {
      case RoastAsamasi.analiz:
        return 0;
      case RoastAsamasi.tonAyari:
        return 1;
      case RoastAsamasi.metinUretimi:
      case RoastAsamasi.savasAnalizi:
        return 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final renk = UygulamaMetinleri.karakterRengi(karakter);
    final adim = _adim;

    return CamKartV2(
      aktif: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          SizedBox(
            width: 96,
            height: 96,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const SizedBox.expand(
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                KarakterAvatar(
                      ikon: UygulamaMetinleri.karakterIkonu(karakter),
                      renk: renk,
                      boyut: 72,
                    )
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .scale(
                      begin: const Offset(0.94, 0.94),
                      end: const Offset(1.04, 1.04),
                      duration: 900.ms,
                      curve: Curves.easeInOut,
                    ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.anaYukleniyorBaslik(karakter),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          AnimatedSwitcher(
            duration: AppMotion.normal,
            child: Text(
              UygulamaMetinleri.asamaMesaji(asama),
              key: ValueKey(asama),
              textAlign: TextAlign.center,
              style: TextStyle(color: context.metinIkincil, fontSize: 13),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: List.generate(3, (i) {
              final tamam = i <= adim;
              return Expanded(
                child: AnimatedContainer(
                  duration: AppMotion.yavas,
                  height: 4,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.tamRadius,
                    gradient: tamam ? UygulamaRenkleri.anaGradyan : null,
                    color: tamam ? null : context.yuzeyAcikRengi,
                  ),
                ),
              );
            }),
          ),
          if (kismiMetin != null && kismiMetin!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg - 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.yuzeyAcikRengi,
                borderRadius: AppRadius.mdRadius,
              ),
              child: Text(
                kismiMetin!,
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
          ],
        ],
      ),
    ).animate().fadeIn(duration: AppMotion.normal);
  }
}
