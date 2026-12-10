import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../cekirdek/sabitler/metinler.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/servisler/servis_kayit.dart';
import '../../../cekirdek/tasarim/arka_plan.dart';
import '../../../cekirdek/tasarim/sayfa_gecisleri.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../cekirdek/tema/uygulama_temasi.dart';
import '../../kapsayici/sunum/ana_kapsayici_sayfa.dart';
import 'onboarding_sayfasi.dart';

class SplashSayfasi extends StatefulWidget {
  const SplashSayfasi({super.key});

  @override
  State<SplashSayfasi> createState() => _SplashSayfasiState();
}

class _SplashSayfasiState extends State<SplashSayfasi> {
  Timer? _zamanlayici;

  @override
  void initState() {
    super.initState();
    _zamanlayici = Timer(const Duration(milliseconds: 2200), _devamEt);
  }

  @override
  void dispose() {
    _zamanlayici?.cancel();
    super.dispose();
  }

  void _devamEt() {
    if (!mounted) return;
    final onboardingTamamlandi =
        servisBulucu<SharedPreferences>().getBool('onboarding_tamamlandi') ??
        false;

    Navigator.of(context).pushReplacement(
      SolunmaGecis(
        sayfa:
            onboardingTamamlandi
                ? const AnaKapsayiciSayfa()
                : const OnboardingSayfasi(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraArkaPlan(
        yogunluk: 1.3,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                    width: 128,
                    height: 128,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: UygulamaRenkleri.anaRenk.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: UygulamaRenkleri.anaRenk.withValues(
                            alpha: 0.45,
                          ),
                          blurRadius: 60,
                          spreadRadius: -6,
                        ),
                        BoxShadow(
                          color: UygulamaRenkleri.vurguRenk.withValues(
                            alpha: 0.25,
                          ),
                          blurRadius: 80,
                          spreadRadius: -10,
                          offset: const Offset(-10, -10),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/ikon/app_icon_v3.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 500.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    duration: 700.ms,
                    curve: AppMotion.bouncy,
                  ),
              const SizedBox(height: AppSpacing.xl),
              ShaderMask(
                    shaderCallback:
                        (r) => const LinearGradient(
                          colors: [
                            UygulamaRenkleri.anaRenkAcik,
                            UygulamaRenkleri.vurguRenk,
                          ],
                        ).createShader(r),
                    child: Text(
                      UygulamaMetinleri.uygulamaAdi,
                      style: UygulamaTemasi.baslikFontu(
                        fontSize: 38,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -1,
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 600.ms)
                  .slideY(begin: 0.2, curve: AppMotion.standart),
              const SizedBox(height: AppSpacing.xs),
              Text(
                UygulamaMetinleri.slogan,
                style: TextStyle(
                  color: context.metinIkincil,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ).animate().fadeIn(delay: 600.ms, duration: 600.ms),
              const SizedBox(height: AppSpacing.xxl),
              SizedBox(
                width: 120,
                child: ClipRRect(
                  borderRadius: AppRadius.tamRadius,
                  child: const LinearProgressIndicator(minHeight: 3),
                ),
              ).animate().fadeIn(delay: 900.ms),
            ],
          ),
        ),
      ),
    );
  }
}
