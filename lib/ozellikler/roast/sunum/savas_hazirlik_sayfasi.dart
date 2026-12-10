import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cekirdek/is_mantigi/ayarlar_cubiti.dart';
import '../../../cekirdek/sabitler/metinler.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/sabitler/tipler.dart';
import '../../../cekirdek/tasarim/app_buton.dart';
import '../../../cekirdek/tasarim/arka_plan.dart';
import '../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../cekirdek/tasarim/cam_kart_v2.dart';
import '../../../cekirdek/tasarim/durum_banner.dart';
import '../../../cekirdek/tasarim/haptik.dart';
import '../../../cekirdek/tasarim/resim_kaynak_secici.dart';
import '../../../cekirdek/tasarim/sayfa_gecisleri.dart';
import '../../../cekirdek/tasarim/simulasyon_banner.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../is_mantigi/savas_cubiti.dart';
import '../is_mantigi/savas_durum.dart';
import 'bilesenler/karakter_secici.dart';
import 'savas_sonuc_sayfasi.dart';

class SavasHazirlikSayfasi extends StatefulWidget {
  const SavasHazirlikSayfasi({super.key});

  @override
  State<SavasHazirlikSayfasi> createState() => _SavasHazirlikSayfasiState();
}

class _SavasHazirlikSayfasiState extends State<SavasHazirlikSayfasi> {
  String? _ozelPrompt;
  File? _foto1;
  File? _foto2;

  @override
  void initState() {
    super.initState();
    _fotograflariGuncelle(context.read<SavasCubiti>().state);
  }

  void _fotograflariGuncelle(SavasDurum durum) {
    if (durum is SavasFotograflarGuncellendi) {
      _foto1 = durum.fotograf1;
      _foto2 = durum.fotograf2;
    } else if (durum is SavasBasarili) {
      _foto1 = durum.fotograf1;
      _foto2 = durum.fotograf2;
    } else if (durum is SavasBaslangic) {
      _foto1 = null;
      _foto2 = null;
    }
  }

  bool get _hazir => _foto1 != null && _foto2 != null;

  Future<void> _kaynakSec(int sira) async {
    Haptik.selectionClick();
    final kaynak = await ResimKaynakSecici.goster(context);
    if (kaynak != null && mounted) {
      await context.read<SavasCubiti>().fotografSec(sira: sira, kaynak: kaynak);
    }
  }

  Future<void> _hakemSecVeBaslat() async {
    Haptik.mediumImpact();
    final l10n = AppLocalizations.of(context)!;
    final karakter = await karakterSeciciGoster(
      context,
      baslik: l10n.savasHazirlikHakemSec,
    );
    if (karakter == null || !mounted) return;
    if (karakter == UygulamaMetinleri.karakterOzel) {
      final tamam = await _ozelHakemDialogGoster();
      if (!tamam || !mounted) return;
    }
    await context.read<SavasCubiti>().savasBaslat(
      karakter: karakter,
      ozelPrompt: _ozelPrompt,
    );
  }

  Future<bool> _ozelHakemDialogGoster() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: _ozelPrompt);
    final formKey = GlobalKey<FormState>();

    final sonuc = await showDialog<String>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(l10n.savasHazirlikHakemStili),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.savasHazirlikHakemAciklama),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: controller,
                    autofocus: true,
                    maxLines: 3,
                    maxLength: 100,
                    decoration: InputDecoration(
                      hintText: l10n.savasHazirlikHakemHint,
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
                child: Text(l10n.savasHazirlikBaslatButon),
              ),
            ],
          ),
    );
    if (sonuc == null) return false;
    setState(() => _ozelPrompt = sonuc);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocConsumer<SavasCubiti, SavasDurum>(
      listener: (context, durum) {
        setState(() => _fotograflariGuncelle(durum));
        if (durum is SavasHata) {
          DurumBanner.goster(
            context,
            mesaj: UygulamaMetinleri.hataMesaji(
              durum.tip,
              ekMesaj: durum.mesaj,
            ),
            tip: DurumBannerTip.hata,
          );
        } else if (durum is SavasBasarili) {
          Navigator.of(context).push(
            SolunmaGecis(
              sayfa: SavasSonucSayfasi(
                savas: durum.savas,
                fotograf1: durum.fotograf1,
                fotograf2: durum.fotograf2,
              ),
            ),
          );
        }
      },
      builder: (context, durum) {
        final yukleniyor = durum is SavasYukleniyor;
        return Scaffold(
          appBar: AppBar(title: Text(l10n.savasHazirlikBaslik)),
          extendBodyBehindAppBar: true,
          body: AuroraArkaPlan(
            ustRenk: UygulamaRenkleri.neonPembe,
            altRenk: UygulamaRenkleri.neonMavi,
            child: SafeArea(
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
                          Text(
                            l10n.savasHazirlikIkiKurban,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ).animate().fadeIn().slideY(begin: -0.1),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            l10n.savasHazirlikAltYazi,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: context.metinIkincil),
                          ).animate().fadeIn(delay: 150.ms),
                          const SizedBox(height: AppSpacing.xl),
                          SizedBox(
                            height: 250,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: _FotoSecici(
                                        indeks: 1,
                                        foto: _foto1,
                                        renk: UygulamaRenkleri.neonMavi,
                                        onTap:
                                            yukleniyor
                                                ? null
                                                : () => _kaynakSec(1),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(
                                      child: _FotoSecici(
                                        indeks: 2,
                                        foto: _foto2,
                                        renk: UygulamaRenkleri.neonPembe,
                                        onTap:
                                            yukleniyor
                                                ? null
                                                : () => _kaynakSec(2),
                                      ),
                                    ),
                                  ],
                                ),
                                const _VsRozeti(),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          if (yukleniyor)
                            _SavasYukleniyor(asama: durum.asama)
                          else ...[
                            AppButon(
                              metin: l10n.savasHazirlikBaslat,
                              ikon: Icons.flash_on_rounded,
                              gradyan: const LinearGradient(
                                colors: [
                                  UygulamaRenkleri.neonMavi,
                                  UygulamaRenkleri.anaRenk,
                                  UygulamaRenkleri.neonPembe,
                                ],
                              ),
                              onTap: _hazir ? _hakemSecVeBaslat : null,
                            ),
                            if (!_hazir) ...[
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                l10n.savasHazirlikIkiFotoGerekli,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: context.metinUcuncul,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ],
                          const SizedBox(height: AppSpacing.lg),
                          const _SimulasyonSatiri(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _VsRozeti extends StatelessWidget {
  const _VsRozeti();

  @override
  Widget build(BuildContext context) {
    return Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [UygulamaRenkleri.neonPembe, UygulamaRenkleri.anaRenk],
            ),
            border: Border.all(
              color: Theme.of(context).scaffoldBackgroundColor,
              width: 4,
            ),
            boxShadow: AppShadow.parilti(UygulamaRenkleri.neonPembe),
          ),
          alignment: Alignment.center,
          child: const Text(
            'VS',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
              fontSize: 18,
            ),
          ),
        )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(1.08, 1.08),
          duration: 1.seconds,
          curve: Curves.easeInOut,
        );
  }
}

class _FotoSecici extends StatelessWidget {
  final int indeks;
  final File? foto;
  final Color renk;
  final VoidCallback? onTap;

  const _FotoSecici({
    required this.indeks,
    required this.foto,
    required this.renk,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dolu = foto != null;

    return Semantics(
      button: true,
      label: l10n.savasHazirlikKurbanEtiket(indeks),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.normal,
          curve: AppMotion.standart,
          decoration: BoxDecoration(
            color: context.yuzeyRengi,
            borderRadius: AppRadius.xlRadius,
            border: Border.all(
              color: dolu ? renk : renk.withValues(alpha: 0.35),
              width: dolu ? 2 : 1.4,
            ),
            boxShadow: dolu ? AppShadow.parilti(renk, guc: 0.6) : null,
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(
              Radius.circular(AppRadius.xl - 2),
            ),
            child:
                dolu
                    ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.file(foto!, fit: BoxFit.cover, cacheWidth: 600),
                        Positioned(
                          left: AppSpacing.sm,
                          bottom: AppSpacing.sm,
                          child: Rozet(
                            metin: l10n.savasHazirlikKurbanEtiket(indeks),
                            renk: Colors.white,
                          ),
                        ),
                        Positioned(
                          right: AppSpacing.sm,
                          top: AppSpacing.sm,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.5),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.edit_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    )
                    : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: renk.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.add_a_photo_outlined,
                            color: renk,
                            size: 26,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          l10n.savasHazirlikKurbanEtiket(indeks),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.savasHazirlikFotoEkle,
                          style: TextStyle(
                            color: context.metinIkincil,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
          ),
        ),
      ),
    );
  }
}

class _SavasYukleniyor extends StatelessWidget {
  final RoastAsamasi asama;
  const _SavasYukleniyor({required this.asama});

  @override
  Widget build(BuildContext context) {
    return CamKartV2(
      aktif: true,
      vurgu: UygulamaRenkleri.neonPembe,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          const SizedBox(
            width: 36,
            height: 36,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: UygulamaRenkleri.neonPembe,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            UygulamaMetinleri.asamaMesaji(asama),
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    ).animate().fadeIn();
  }
}

class _SimulasyonSatiri extends StatelessWidget {
  const _SimulasyonSatiri();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final aktif = context.select<AyarlarCubiti, bool>(
      (c) => c.state.simulasyonModu,
    );
    return Center(
      child: FilterChip(
        avatar: Icon(
          Icons.science_outlined,
          size: 18,
          color: aktif ? UygulamaRenkleri.uyari : context.metinIkincil,
        ),
        label: Text(l10n.anaSimulasyonModu),
        selected: aktif,
        selectedColor: UygulamaRenkleri.uyari.withValues(alpha: 0.16),
        onSelected: (v) {
          Haptik.lightImpact();
          context.read<AyarlarCubiti>().simulasyonModuDegistir(v);
        },
      ),
    );
  }
}
