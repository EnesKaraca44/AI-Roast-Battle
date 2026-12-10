import 'package:flutter/material.dart';

/// Temadan bağımsız, koyu zemin için yarı saydam kart.
///
/// Paylaşım görsellerinde (story kartları) kullanılır: bu görseller her zaman
/// koyu arka planla üretildiğinden uygulama temasına bağlı olmamalıdır.
class CamKart extends StatelessWidget {
  final Widget child;
  final double? bulaniklik;
  final double? kenarYaricap;
  final Color? renk;
  final double? kenarGenislik;
  final EdgeInsetsGeometry? padding;

  const CamKart({
    super.key,
    required this.child,
    this.bulaniklik,
    this.kenarYaricap,
    this.renk,
    this.kenarGenislik,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(kenarYaricap ?? 24);
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: renk ?? Colors.white.withValues(alpha: 0.06),
        borderRadius: radius,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.10),
          width: kenarGenislik ?? 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.10),
            Colors.white.withValues(alpha: 0.03),
          ],
        ),
      ),
      child: child,
    );
  }
}
