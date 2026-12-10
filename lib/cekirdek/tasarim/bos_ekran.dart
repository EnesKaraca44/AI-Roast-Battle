import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../sabitler/renkler.dart';
import 'tokenlar.dart';

class BosEkran extends StatelessWidget {
  final IconData ikon;
  final String baslik;
  final String? aciklama;
  final Widget? aksiyon;
  final Color? renk;

  const BosEkran({
    super.key,
    required this.ikon,
    required this.baslik,
    this.aciklama,
    this.aksiyon,
    this.renk,
  });

  @override
  Widget build(BuildContext context) {
    final vurgu = renk ?? UygulamaRenkleri.anaRenk;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        vurgu.withValues(alpha: 0.22),
                        vurgu.withValues(alpha: 0.04),
                      ],
                    ),
                    border: Border.all(color: vurgu.withValues(alpha: 0.25)),
                  ),
                  child: Icon(ikon, size: 38, color: vurgu),
                )
                .animate()
                .fadeIn(duration: AppMotion.yavas)
                .scale(begin: const Offset(0.8, 0.8), curve: AppMotion.bouncy),
            const SizedBox(height: AppSpacing.lg),
            Text(
              baslik,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (aciklama != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                aciklama!,
                textAlign: TextAlign.center,
                style: TextStyle(color: context.metinIkincil, height: 1.5),
              ),
            ],
            if (aksiyon != null) ...[
              const SizedBox(height: AppSpacing.lg),
              aksiyon!,
            ],
          ],
        ),
      ),
    );
  }
}
