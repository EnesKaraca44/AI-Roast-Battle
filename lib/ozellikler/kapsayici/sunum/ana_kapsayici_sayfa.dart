import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cekirdek/is_mantigi/ayarlar_cubiti.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/tasarim/haptik.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../../gecmis/sunum/gecmis_sayfasi.dart';
import '../../roast/sunum/ana_sayfa.dart';
import '../../vitrin/sunum/vitrin_sayfasi.dart';

class AnaKapsayiciSayfa extends StatefulWidget {
  final List<Widget>? testSayfalar;

  const AnaKapsayiciSayfa({super.key, this.testSayfalar});

  /// Alt sayfalardan sekme değiştirmek için: `AnaKapsayiciSayfa.sekmeyeGit(context, 0)`.
  static void sekmeyeGit(BuildContext context, int indeks) {
    context.findAncestorStateOfType<_AnaKapsayiciSayfaState>()?._sayfaDegistir(
      indeks,
    );
  }

  @override
  State<AnaKapsayiciSayfa> createState() => _AnaKapsayiciSayfaState();
}

class _AnaKapsayiciSayfaState extends State<AnaKapsayiciSayfa> {
  int _seciliIndeks = 0;

  late final List<Widget> _sayfalar;

  @override
  void initState() {
    super.initState();
    _sayfalar =
        widget.testSayfalar ??
        const [AnaSayfa(), VitrinSayfasi(), GecmisSayfasi()];
  }

  void _sayfaDegistir(int index) {
    if (_seciliIndeks != index) {
      Haptik.selectionClick();
      setState(() => _seciliIndeks = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEn = context.select<AyarlarCubiti, bool>(
      (c) => c.state.dilSecimi == 'en',
    );
    final l10n = AppLocalizations.of(context);

    final sekmeler = [
      _Sekme(
        ikon: Icons.local_fire_department_outlined,
        seciliIkon: Icons.local_fire_department_rounded,
        etiket: l10n?.navAnaSayfa ?? (isEn ? 'Home' : 'Ana Sayfa'),
      ),
      _Sekme(
        ikon: Icons.emoji_events_outlined,
        seciliIkon: Icons.emoji_events_rounded,
        etiket: l10n?.navVitrin ?? (isEn ? 'Showcase' : 'Onur Tablosu'),
      ),
      _Sekme(
        ikon: Icons.history_rounded,
        seciliIkon: Icons.history_rounded,
        etiket: l10n?.navGecmis ?? (isEn ? 'History' : 'Geçmiş'),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _seciliIndeks, children: _sayfalar),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Semantics(
            container: true,
            label: isEn ? 'Main navigation tabs' : 'Ana gezinti sekmeleri',
            child: _YuzenNavBar(
              sekmeler: sekmeler,
              secili: _seciliIndeks,
              onSec: _sayfaDegistir,
            ),
          ),
        ),
      ),
    );
  }
}

class _Sekme {
  final IconData ikon;
  final IconData seciliIkon;
  final String etiket;
  const _Sekme({
    required this.ikon,
    required this.seciliIkon,
    required this.etiket,
  });
}

class _YuzenNavBar extends StatelessWidget {
  final List<_Sekme> sekmeler;
  final int secili;
  final ValueChanged<int> onSec;

  const _YuzenNavBar({
    required this.sekmeler,
    required this.secili,
    required this.onSec,
  });

  @override
  Widget build(BuildContext context) {
    final karanlik = context.karanlikMi;
    return ClipRRect(
      borderRadius: AppRadius.tamRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 64,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: (karanlik
                    ? UygulamaRenkleri.yuzeyAcik
                    : UygulamaRenkleri.acikYuzey)
                .withValues(alpha: karanlik ? 0.82 : 0.9),
            borderRadius: AppRadius.tamRadius,
            border: Border.all(color: context.cizgiRengi),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: karanlik ? 0.4 : 0.08),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Seçili sekmenin arkasında kayan tek gösterge.
              AnimatedAlign(
                alignment: Alignment(
                  sekmeler.length < 2
                      ? 0
                      : -1 + 2 * secili / (sekmeler.length - 1),
                  0,
                ),
                duration: AppMotion.yavas,
                curve: Curves.easeOutQuint,
                child: FractionallySizedBox(
                  widthFactor: 1 / sekmeler.length,
                  heightFactor: 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: AppRadius.tamRadius,
                        color: UygulamaRenkleri.anaRenk.withValues(
                          alpha: karanlik ? 0.18 : 0.12,
                        ),
                        border: Border.all(
                          color: UygulamaRenkleri.anaRenk.withValues(
                            alpha: 0.22,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: List.generate(sekmeler.length, (i) {
                  final s = sekmeler[i];
                  final aktif = i == secili;
                  return Expanded(
                    child: _NavOgesi(
                      sekme: s,
                      aktif: aktif,
                      onTap: () => onSec(i),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavOgesi extends StatelessWidget {
  final _Sekme sekme;
  final bool aktif;
  final VoidCallback onTap;

  const _NavOgesi({
    required this.sekme,
    required this.aktif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final renk =
        aktif
            ? (context.karanlikMi
                ? UygulamaRenkleri.anaRenkAcik
                : UygulamaRenkleri.anaRenk)
            : context.metinIkincil;
    return Semantics(
      selected: aktif,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: aktif ? 1.08 : 1,
                duration: AppMotion.normal,
                curve: AppMotion.bouncy,
                child: Icon(
                  aktif ? sekme.seciliIkon : sekme.ikon,
                  size: 22,
                  color: renk,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                sekme.etiket,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: renk,
                  fontWeight: aktif ? FontWeight.w700 : FontWeight.w600,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
