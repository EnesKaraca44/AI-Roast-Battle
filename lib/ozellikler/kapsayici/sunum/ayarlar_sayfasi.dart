import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../cekirdek/is_mantigi/ayarlar_cubiti.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/servisler/gecmis_servisi.dart';
import '../../../cekirdek/servisler/istatistik_servisi.dart';
import '../../../cekirdek/servisler/servis_kayit.dart';
import '../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../cekirdek/tasarim/haptik.dart';
import '../../../cekirdek/tasarim/sayfa_gecisleri.dart';
import '../../../cekirdek/tasarim/seviye_karti.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../../giris/sunum/splash_sayfasi.dart';
import 'gizlilik_politikasi_sayfasi.dart';

class AyarlarSayfasi extends StatelessWidget {
  const AyarlarSayfasi({super.key});

  static const String surum = '1.0.0';

  void _verileriTemizlemeDialogu(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder:
          (ctx) => AlertDialog(
            icon: const Icon(
              Icons.warning_amber_rounded,
              color: UygulamaRenkleri.hata,
              size: 32,
            ),
            title: Text(l10n.ayarlarVeriSifirlaBaslik),
            content: Text(
              l10n.ayarlarVeriSifirlaAciklama,
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.ayarlarVazgec),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: UygulamaRenkleri.hata,
                ),
                onPressed: () async {
                  final ayarlar = context.read<AyarlarCubiti>();
                  final navigator = Navigator.of(context);
                  await servisBulucu<SharedPreferences>().clear();
                  await servisBulucu<GecmisServisi>().temizle();
                  await servisBulucu<IstatistikServisi>().sifirla();
                  ayarlar.yenidenYukle();
                  await navigator.pushAndRemoveUntil(
                    SolunmaGecis(sayfa: const SplashSayfasi()),
                    (_) => false,
                  );
                },
                child: Text(l10n.ayarlarEvetSil),
              ),
            ],
          ),
    );
  }

  void _dilSecimDialogu(BuildContext context, String seciliDil) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<AyarlarCubiti>();
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        Widget secenek(String kod, String ad, String bayrak) => ListTile(
          leading: Text(bayrak, style: const TextStyle(fontSize: 24)),
          title: Text(ad),
          trailing:
              seciliDil == kod
                  ? const Icon(
                    Icons.check_circle_rounded,
                    color: UygulamaRenkleri.anaRenk,
                  )
                  : null,
          onTap: () {
            Haptik.selectionClick();
            cubit.dilDegistir(kod);
            Navigator.pop(ctx);
          },
        );
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.sm,
              0,
              AppSpacing.sm,
              AppSpacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.sm,
                    0,
                    AppSpacing.sm,
                    AppSpacing.sm,
                  ),
                  child: Text(
                    l10n.ayarlarDilSecimiBaslik,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                ),
                secenek('tr', l10n.ayarlarTurkce, '🇹🇷'),
                secenek('en', l10n.ayarlarIngilizce, '🇬🇧'),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<AyarlarCubiti>().state;
    final cubit = context.read<AyarlarCubiti>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ayarlarBaslik)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg - 4,
          AppSpacing.xs,
          AppSpacing.lg - 4,
          AppSpacing.xxl,
        ),
        physics: const BouncingScrollPhysics(),
        children: [
          const SeviyeKarti(),
          const SizedBox(height: AppSpacing.lg),

          BolumBasligi(l10n.ayarlarGorunum),
          _Grup(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    _IkonKutusu(
                      ikon: Icons.palette_outlined,
                      renk: UygulamaRenkleri.anaRenkAcik,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Text(
                      l10n.ayarlarTema,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  0,
                  AppSpacing.md,
                  AppSpacing.md,
                ),
                child: _TemaSecici(
                  secili: state.temaModu,
                  secenekler: [
                    (
                      ThemeMode.system,
                      Icons.brightness_auto_outlined,
                      l10n.ayarlarTemaSistem,
                    ),
                    (
                      ThemeMode.dark,
                      Icons.dark_mode_outlined,
                      l10n.ayarlarTemaKaranlik,
                    ),
                    (
                      ThemeMode.light,
                      Icons.light_mode_outlined,
                      l10n.ayarlarTemaAydinlik,
                    ),
                  ],
                  onSecildi: (mod) {
                    Haptik.selectionClick();
                    cubit.temaModuDegistir(mod);
                  },
                ),
              ),
              const _Ayrac(),
              _AyarSatiri(
                ikon: Icons.translate_rounded,
                renk: UygulamaRenkleri.vurguRenk,
                baslik: l10n.ayarlarDil,
                deger:
                    state.dilSecimi == 'tr'
                        ? l10n.ayarlarTurkce
                        : l10n.ayarlarIngilizce,
                onTap: () {
                  Haptik.selectionClick();
                  _dilSecimDialogu(context, state.dilSecimi);
                },
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),
          BolumBasligi(l10n.ayarlarTercihler),
          _Grup(
            children: [
              _AyarSatiri(
                ikon: Icons.science_outlined,
                renk: UygulamaRenkleri.uyari,
                baslik: l10n.anaSimulasyonModu,
                altBaslik: l10n.ayarlarSimulasyonAlt,
                trailing: Switch(
                  value: state.simulasyonModu,
                  onChanged: (v) {
                    Haptik.lightImpact();
                    cubit.simulasyonModuDegistir(v);
                  },
                ),
              ),
              const _Ayrac(),
              _AyarSatiri(
                ikon: Icons.notifications_none_rounded,
                renk: UygulamaRenkleri.neonPembe,
                baslik: l10n.ayarlarBildirimler,
                trailing: Switch(
                  value: state.bildirimAcik,
                  onChanged: (v) {
                    Haptik.lightImpact();
                    cubit.bildirimDegistir(v);
                  },
                ),
              ),
              const _Ayrac(),
              _AyarSatiri(
                ikon: Icons.vibration_rounded,
                renk: UygulamaRenkleri.basari,
                baslik: l10n.ayarlarTitresim,
                trailing: Switch(
                  value: state.titresimAcik,
                  onChanged: (v) {
                    cubit.titresimDegistir(v);
                    Haptik.lightImpact();
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),
          BolumBasligi(l10n.ayarlarHakkinda),
          _Grup(
            children: [
              _AyarSatiri(
                ikon: Icons.favorite_border_rounded,
                renk: UygulamaRenkleri.neonPembe,
                baslik: l10n.ayarlarUygulamayiPaylas,
                altBaslik: l10n.ayarlarUygulamayiPaylasAlt,
                onTap: () {
                  Haptik.lightImpact();
                  SharePlus.instance.share(
                    ShareParams(text: l10n.ayarlarPaylasMesaji),
                  );
                },
              ),
              const _Ayrac(),
              _AyarSatiri(
                ikon: Icons.shield_outlined,
                renk: UygulamaRenkleri.neonMavi,
                baslik: l10n.ayarlarGizlilik,
                onTap: () {
                  Navigator.push(
                    context,
                    KaydirmaliGecis(sayfa: const GizlilikPolitikasiSayfasi()),
                  );
                },
              ),
              const _Ayrac(),
              _AyarSatiri(
                ikon: Icons.info_outline_rounded,
                renk: context.metinIkincil,
                baslik: l10n.ayarlarSurum,
                deger: surum,
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),
          BolumBasligi(l10n.ayarlarVeriGuvenlik, renk: UygulamaRenkleri.hata),
          _Grup(
            children: [
              _AyarSatiri(
                ikon: Icons.delete_forever_outlined,
                renk: UygulamaRenkleri.hata,
                baslik: l10n.ayarlarVeriSifirlaBaslik,
                baslikRenk: UygulamaRenkleri.hata,
                altBaslik: l10n.ayarlarSifirlaAlt,
                onTap: () {
                  Haptik.mediumImpact();
                  _verileriTemizlemeDialogu(context);
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: Text(
              '${l10n.uygulamaAdi} · v$surum',
              style: TextStyle(color: context.metinUcuncul, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _Grup extends StatelessWidget {
  final List<Widget> children;
  const _Grup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.yuzeyRengi,
        borderRadius: AppRadius.lgRadius,
        border: Border.all(color: context.cizgiRengi),
        boxShadow: AppShadow.yumusak(context),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(children: children),
      ),
    );
  }
}

class _Ayrac extends StatelessWidget {
  const _Ayrac();

  @override
  Widget build(BuildContext context) => const Divider(indent: 68, height: 1);
}

class _IkonKutusu extends StatelessWidget {
  final IconData ikon;
  final Color renk;
  const _IkonKutusu({required this.ikon, required this.renk});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: renk.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(ikon, size: 20, color: renk),
    );
  }
}

class _AyarSatiri extends StatelessWidget {
  final IconData ikon;
  final Color renk;
  final String baslik;
  final String? altBaslik;
  final String? deger;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? baslikRenk;

  const _AyarSatiri({
    required this.ikon,
    required this.renk,
    required this.baslik,
    this.altBaslik,
    this.deger,
    this.trailing,
    this.onTap,
    this.baslikRenk,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      shape: const RoundedRectangleBorder(),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 2,
      ),
      leading: _IkonKutusu(ikon: ikon, renk: renk),
      title: Text(
        baslik,
        style: baslikRenk == null ? null : TextStyle(color: baslikRenk),
      ),
      subtitle: altBaslik == null ? null : Text(altBaslik!),
      trailing:
          trailing ??
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (deger != null)
                Text(
                  deger!,
                  style: TextStyle(color: context.metinIkincil, fontSize: 14),
                ),
              if (onTap != null)
                Icon(Icons.chevron_right_rounded, color: context.metinUcuncul),
            ],
          ),
    );
  }
}

/// Üç seçenekli tema seçici: ikon üstte, etiket altta, dar ekranlarda sığar.
class _TemaSecici extends StatelessWidget {
  final ThemeMode secili;
  final List<(ThemeMode, IconData, String)> secenekler;
  final ValueChanged<ThemeMode> onSecildi;

  const _TemaSecici({
    required this.secili,
    required this.secenekler,
    required this.onSecildi,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.yuzeyAcikRengi,
        borderRadius: AppRadius.mdRadius,
        border: Border.all(color: context.cizgiRengi),
      ),
      child: Row(
        children: [
          for (final (mod, ikon, etiket) in secenekler)
            Expanded(
              child: Semantics(
                button: true,
                selected: mod == secili,
                label: etiket,
                excludeSemantics: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSecildi(mod),
                  child: AnimatedContainer(
                    duration: AppMotion.hizli,
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color:
                          mod == secili
                              ? UygulamaRenkleri.anaRenk.withValues(alpha: 0.2)
                              : Colors.transparent,
                      borderRadius: AppRadius.smRadius,
                      border: Border.all(
                        color:
                            mod == secili
                                ? UygulamaRenkleri.anaRenk.withValues(
                                  alpha: 0.6,
                                )
                                : Colors.transparent,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          ikon,
                          size: 20,
                          color:
                              mod == secili
                                  ? UygulamaRenkleri.anaRenkAcik
                                  : context.metinIkincil,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          etiket,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                mod == secili
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                            color:
                                mod == secili
                                    ? context.metinBirincil
                                    : context.metinIkincil,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
