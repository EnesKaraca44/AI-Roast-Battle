import 'package:flutter/material.dart';
import '../sabitler/renkler.dart';
import 'tokenlar.dart';

/// Uygulamanın temel kart yüzeyi.
///
/// Önceki sürüm her kartta `BackdropFilter` kullanıyordu; düz arka plan
/// üzerinde görsel fark yaratmadan ciddi performans maliyeti vardı. Bu sürüm
/// ince kenarlık + hafif gradyan ile aynı "cam" hissini çok daha ucuza verir.
class CamKartV2 extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? kenarYaricap;
  final LinearGradient? kenarGradyan;
  final bool aktif;
  final Color? vurgu;
  final VoidCallback? onTap;

  const CamKartV2({
    super.key,
    required this.child,
    this.padding,
    this.kenarYaricap,
    this.kenarGradyan,
    this.aktif = false,
    this.vurgu,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(kenarYaricap ?? AppRadius.lg);
    final renk = vurgu ?? UygulamaRenkleri.anaRenk;
    final karanlik = context.karanlikMi;

    final kart = AnimatedContainer(
      duration: AppMotion.normal,
      curve: AppMotion.standart,
      decoration: BoxDecoration(
        borderRadius: radius,
        color: context.yuzeyRengi,
        border: Border.all(
          color:
              aktif
                  ? renk.withValues(alpha: karanlik ? 0.55 : 0.45)
                  : context.cizgiRengi,
          width: aktif ? 1.4 : 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors:
              aktif
                  ? [
                    renk.withValues(alpha: karanlik ? 0.16 : 0.10),
                    context.yuzeyRengi,
                  ]
                  : karanlik
                  ? [UygulamaRenkleri.yuzeyAcik, UygulamaRenkleri.yuzey]
                  : [UygulamaRenkleri.acikYuzey, UygulamaRenkleri.acikYuzey],
        ),
        boxShadow:
            aktif
                ? AppShadow.parilti(renk, guc: 0.6)
                : AppShadow.yumusak(context),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: padding ?? AppSpacing.kartPadding,
            child: child,
          ),
        ),
      ),
    );

    return ClipRRect(borderRadius: radius, child: kart);
  }
}
