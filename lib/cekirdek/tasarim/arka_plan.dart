import 'package:flutter/material.dart';
import '../sabitler/renkler.dart';

/// Ekranların arkasına yerleştirilen yumuşak "aurora" ışımaları.
///
/// Statik radyal gradyanlardan oluşur; animasyonlu blur filtresine göre
/// GPU maliyeti ihmal edilebilir düzeydedir.
class AuroraArkaPlan extends StatelessWidget {
  final Widget child;
  final Color? ustRenk;
  final Color? altRenk;
  final double yogunluk;

  const AuroraArkaPlan({
    super.key,
    required this.child,
    this.ustRenk,
    this.altRenk,
    this.yogunluk = 1,
  });

  @override
  Widget build(BuildContext context) {
    final karanlik = context.karanlikMi;
    final carpan = (karanlik ? 1.0 : 0.55) * yogunluk;

    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(color: Theme.of(context).scaffoldBackgroundColor),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.9, -1.05),
                  radius: 0.95,
                  colors: [
                    (ustRenk ?? UygulamaRenkleri.anaRenk).withValues(
                      alpha: 0.22 * carpan,
                    ),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-1.1, 0.35),
                  radius: 0.85,
                  colors: [
                    (altRenk ?? UygulamaRenkleri.vurguRenk).withValues(
                      alpha: 0.09 * carpan,
                    ),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}
