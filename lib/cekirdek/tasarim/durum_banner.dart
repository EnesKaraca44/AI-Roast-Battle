import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../sabitler/renkler.dart';
import 'tokenlar.dart';

enum DurumBannerTip { basari, hata, bilgi }

/// Ekranın üstünden kayarak gelen bildirim balonu.
class DurumBanner extends StatelessWidget {
  final String mesaj;
  final DurumBannerTip tip;

  const DurumBanner({
    super.key,
    required this.mesaj,
    this.tip = DurumBannerTip.bilgi,
  });

  static OverlayEntry? _aktif;

  static void goster(
    BuildContext context, {
    required String mesaj,
    DurumBannerTip tip = DurumBannerTip.bilgi,
  }) {
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    // Üst üste binmesin: önceki balonu kaldır.
    if (_aktif?.mounted ?? false) _aktif!.remove();

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder:
          (context) => _BannerOverlay(
            mesaj: mesaj,
            tip: tip,
            onBitti: () {
              if (entry.mounted) entry.remove();
              if (identical(_aktif, entry)) _aktif = null;
            },
          ),
    );
    _aktif = entry;
    overlay.insert(entry);
  }

  Color get _renk {
    switch (tip) {
      case DurumBannerTip.basari:
        return UygulamaRenkleri.basari;
      case DurumBannerTip.hata:
        return UygulamaRenkleri.hata;
      case DurumBannerTip.bilgi:
        return UygulamaRenkleri.anaRenkAcik;
    }
  }

  IconData get _ikon {
    switch (tip) {
      case DurumBannerTip.basari:
        return Icons.check_circle_rounded;
      case DurumBannerTip.hata:
        return Icons.error_rounded;
      case DurumBannerTip.bilgi:
        return Icons.info_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 2,
      ),
      decoration: BoxDecoration(
        color:
            context.karanlikMi
                ? UygulamaRenkleri.yuzeyUst
                : UygulamaRenkleri.acikYuzey,
        borderRadius: AppRadius.mdRadius,
        border: Border.all(color: _renk.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(_ikon, color: _renk, size: 22),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              mesaj,
              style: TextStyle(
                color: context.metinBirincil,
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerOverlay extends StatefulWidget {
  final String mesaj;
  final DurumBannerTip tip;
  final VoidCallback onBitti;

  const _BannerOverlay({
    required this.mesaj,
    required this.tip,
    required this.onBitti,
  });

  @override
  State<_BannerOverlay> createState() => _BannerOverlayState();
}

class _BannerOverlayState extends State<_BannerOverlay> {
  @override
  void initState() {
    super.initState();
    final sure =
        widget.tip == DurumBannerTip.hata
            ? const Duration(milliseconds: 3600)
            : const Duration(milliseconds: 2400);
    Future.delayed(sure, () {
      if (mounted) widget.onBitti();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + AppSpacing.xs,
      left: 0,
      right: 0,
      child: Material(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: widget.onBitti,
          onVerticalDragEnd: (_) => widget.onBitti(),
          child: DurumBanner(mesaj: widget.mesaj, tip: widget.tip)
              .animate()
              .fadeIn(duration: AppMotion.hizli)
              .slideY(
                begin: -0.6,
                duration: AppMotion.normal,
                curve: AppMotion.standart,
              ),
        ),
      ),
    );
  }
}
