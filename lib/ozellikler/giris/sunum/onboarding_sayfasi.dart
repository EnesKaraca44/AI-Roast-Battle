import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/tasarim/app_buton.dart';
import '../../../cekirdek/tasarim/arka_plan.dart';
import '../../../cekirdek/tasarim/haptik.dart';
import '../../../cekirdek/tasarim/sayfa_gecisleri.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../../kapsayici/sunum/ana_kapsayici_sayfa.dart';

class OnboardingSayfasi extends StatefulWidget {
  const OnboardingSayfasi({super.key});

  @override
  State<OnboardingSayfasi> createState() => _OnboardingSayfasiState();
}

class _OnboardingSayfasiState extends State<OnboardingSayfasi> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _ileri(int toplam) async {
    Haptik.lightImpact();
    if (_currentPage < toplam - 1) {
      await _pageController.nextPage(
        duration: AppMotion.yavas,
        curve: AppMotion.standart,
      );
    } else {
      await _tamamla();
    }
  }

  Future<void> _tamamla() async {
    final getIt = GetIt.instance;
    if (getIt.isRegistered<SharedPreferences>()) {
      await getIt<SharedPreferences>().setBool('onboarding_tamamlandi', true);
    }
    if (!mounted) return;
    await Navigator.pushReplacement(
      context,
      SolunmaGecis(sayfa: const AnaKapsayiciSayfa()),
    );
  }

  List<_OnboardingVeri> _sayfalariGetir(AppLocalizations l10n) => [
    _OnboardingVeri(
      baslik: l10n.onboardingHosGeldinizBaslik,
      aciklama: l10n.onboardingHosGeldinizAciklama,
      ikon: Icons.local_fire_department_rounded,
      yanIkonlar: const [Icons.photo_camera_rounded, Icons.auto_awesome],
      renk: UygulamaRenkleri.anaRenk,
    ),
    _OnboardingVeri(
      baslik: l10n.onboardingJudgeSecinBaslik,
      aciklama: l10n.onboardingJudgeSecinAciklama,
      ikon: Icons.theater_comedy_rounded,
      yanIkonlar: const [Icons.gavel_rounded, Icons.mic_rounded],
      renk: UygulamaRenkleri.vurguRenk,
    ),
    _OnboardingVeri(
      baslik: l10n.onboardingZafereUlasinBaslik,
      aciklama: l10n.onboardingZafereUlasinAciklama,
      ikon: Icons.emoji_events_rounded,
      yanIkonlar: const [Icons.flash_on_rounded, Icons.ios_share_rounded],
      renk: UygulamaRenkleri.neonPembe,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final sayfalar = _sayfalariGetir(l10n);
    final isLast = _currentPage == sayfalar.length - 1;
    final renk = sayfalar[_currentPage].renk;

    return Scaffold(
      body: AuroraArkaPlan(
        ustRenk: renk,
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: AnimatedOpacity(
                  duration: AppMotion.normal,
                  opacity: isLast ? 0 : 1,
                  child: TextButton(
                    onPressed: isLast ? null : _tamamla,
                    child: Text(
                      l10n.onboardingAtla,
                      style: TextStyle(color: context.metinIkincil),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: sayfalar.length,
                  onPageChanged: (index) {
                    Haptik.selectionClick();
                    setState(() => _currentPage = index);
                  },
                  itemBuilder:
                      (context, index) =>
                          _OnboardingSayfa(veri: sayfalar[index]),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        sayfalar.length,
                        (index) => AnimatedContainer(
                          duration: AppMotion.normal,
                          curve: AppMotion.standart,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 6,
                          width: _currentPage == index ? 28 : 6,
                          decoration: BoxDecoration(
                            color:
                                _currentPage == index
                                    ? renk
                                    : context.metinUcuncul.withValues(
                                      alpha: 0.5,
                                    ),
                            borderRadius: AppRadius.tamRadius,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl - 4),
                    AppButon(
                      metin:
                          isLast
                              ? l10n.onboardingBaslayalim
                              : l10n.onboardingSonraki,
                      ikon:
                          isLast
                              ? Icons.rocket_launch_rounded
                              : Icons.arrow_forward_rounded,
                      onTap: () => _ileri(sayfalar.length),
                    ),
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

class _OnboardingSayfa extends StatelessWidget {
  final _OnboardingVeri veri;
  const _OnboardingSayfa({required this.veri});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Semantics(
            label: veri.baslik,
            image: true,
            child: _Illustrasyon(veri: veri),
          ),
          const SizedBox(height: AppSpacing.xxl),
          Text(
                veri.baslik,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displaySmall,
              )
              .animate()
              .fadeIn(delay: 150.ms)
              .slideY(begin: 0.15, curve: AppMotion.standart),
          const SizedBox(height: AppSpacing.md),
          Text(
                veri.aciklama,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: context.metinIkincil,
                  height: 1.6,
                ),
              )
              .animate()
              .fadeIn(delay: 300.ms)
              .slideY(begin: 0.15, curve: AppMotion.standart),
        ],
      ),
    );
  }
}

class _Illustrasyon extends StatelessWidget {
  final _OnboardingVeri veri;
  const _Illustrasyon({required this.veri});

  @override
  Widget build(BuildContext context) {
    final renk = veri.renk;
    Widget uydu(IconData ikon, Alignment hiza, int gecikme) => Align(
      alignment: hiza,
      child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: context.yuzeyRengi,
              borderRadius: AppRadius.mdRadius,
              border: Border.all(color: context.cizgiRengi),
              boxShadow: AppShadow.parilti(renk, guc: 0.4),
            ),
            child: Icon(ikon, color: renk, size: 24),
          )
          .animate()
          .fadeIn(delay: gecikme.ms)
          .scale(begin: const Offset(0.6, 0.6), curve: AppMotion.bouncy),
    );

    return SizedBox(
      width: 240,
      height: 220,
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: renk.withValues(alpha: 0.12)),
              ),
            ),
          ),
          Center(
            child: Container(
                  width: 132,
                  height: 132,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [renk, Color.lerp(renk, Colors.black, 0.35)!],
                    ),
                    boxShadow: AppShadow.parilti(renk, guc: 1.4),
                  ),
                  child: Icon(veri.ikon, size: 64, color: Colors.white),
                )
                .animate()
                .fadeIn(duration: 400.ms)
                .scale(begin: const Offset(0.7, 0.7), curve: AppMotion.bouncy),
          ),
          uydu(veri.yanIkonlar[0], const Alignment(-0.95, -0.7), 250),
          uydu(veri.yanIkonlar[1], const Alignment(0.95, 0.75), 350),
        ],
      ),
    );
  }
}

class _OnboardingVeri {
  final String baslik;
  final String aciklama;
  final IconData ikon;
  final List<IconData> yanIkonlar;
  final Color renk;

  const _OnboardingVeri({
    required this.baslik,
    required this.aciklama,
    required this.ikon,
    required this.yanIkonlar,
    required this.renk,
  });
}
