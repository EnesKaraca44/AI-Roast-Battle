import 'package:flutter/material.dart';
import '../sabitler/renkler.dart';
import 'haptik.dart';
import 'tokenlar.dart';

enum AppButonStil { birincil, ikincil, hayalet, tehlike }

/// Uygulama genelinde tutarlı buton bileşeni.
///
/// * [AppButonStil.birincil]: marka gradyanı, parıltı gölgesi.
/// * [AppButonStil.ikincil]: kenarlıklı yüzey butonu.
/// * [AppButonStil.hayalet]: yalnızca metin.
/// * [AppButonStil.tehlike]: geri alınamaz işlemler için.
class AppButon extends StatefulWidget {
  final String metin;
  final VoidCallback? onTap;
  final AppButonStil stil;
  final IconData? ikon;
  final bool yukleniyor;
  final double yukseklik;
  final Gradient? gradyan;

  const AppButon({
    super.key,
    required this.metin,
    this.onTap,
    this.stil = AppButonStil.birincil,
    this.ikon,
    this.yukleniyor = false,
    this.yukseklik = 56,
    this.gradyan,
  });

  @override
  State<AppButon> createState() => _AppButonState();
}

class _AppButonState extends State<AppButon> {
  bool _basili = false;

  bool get _aktif => widget.onTap != null && !widget.yukleniyor;

  void _tikla() {
    Haptik.lightImpact();
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    const radius = AppRadius.mdRadius;

    final (Color onPlan, BoxDecoration dekor) = switch (widget.stil) {
      AppButonStil.birincil => (
        Colors.white,
        BoxDecoration(
          borderRadius: radius,
          gradient: widget.gradyan ?? UygulamaRenkleri.markaGradyan,
          boxShadow:
              _aktif ? AppShadow.parilti(UygulamaRenkleri.anaRenk, guc: 0.8) : null,
        ),
      ),
      AppButonStil.ikincil => (
        context.metinBirincil,
        BoxDecoration(
          borderRadius: radius,
          color: context.yuzeyAcikRengi,
          border: Border.all(color: context.cizgiRengi, width: 1.2),
        ),
      ),
      AppButonStil.hayalet => (
        context.metinIkincil,
        const BoxDecoration(borderRadius: radius),
      ),
      AppButonStil.tehlike => (
        UygulamaRenkleri.hata,
        BoxDecoration(
          borderRadius: radius,
          color: UygulamaRenkleri.hata.withValues(alpha: 0.12),
          border: Border.all(
            color: UygulamaRenkleri.hata.withValues(alpha: 0.35),
          ),
        ),
      ),
    };

    return Semantics(
      button: true,
      enabled: _aktif,
      label: widget.metin,
      excludeSemantics: true,
      child: AnimatedScale(
        scale: _basili ? 0.97 : 1,
        duration: AppMotion.hizli,
        curve: AppMotion.standart,
        child: AnimatedOpacity(
          duration: AppMotion.hizli,
          opacity: widget.onTap == null ? 0.5 : 1,
          child: SizedBox(
            height: widget.yukseklik,
            width: double.infinity,
            child: DecoratedBox(
              decoration: dekor,
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  borderRadius: radius,
                  onTap: _aktif ? _tikla : null,
                  onHighlightChanged: (v) => setState(() => _basili = v),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Center(child: _icerik(onPlan)),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _icerik(Color renk) {
    if (widget.yukleniyor) {
      return SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(strokeWidth: 2.4, color: renk),
      );
    }
    final yazi = Text(
      widget.metin,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: renk,
        fontWeight: FontWeight.w700,
        fontSize: 15,
        letterSpacing: 0.3,
      ),
    );
    if (widget.ikon == null) return yazi;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(widget.ikon, size: 20, color: renk),
        const SizedBox(width: AppSpacing.xs),
        Flexible(child: yazi),
      ],
    );
  }
}
