import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../sabitler/renkler.dart';
import '../../l10n/app_localizations.dart';
import 'haptik.dart';
import 'tokenlar.dart';

class ResimKaynakSecici {
  static Future<ImageSource?> goster(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    return showModalBottomSheet<ImageSource>(
      context: context,
      builder:
          (context) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg - 4,
                0,
                AppSpacing.lg - 4,
                AppSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.kaynakBaslik,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.kaynakAciklama,
                    style: TextStyle(
                      color: context.metinIkincil,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: _KaynakButonu(
                          ikon: Icons.photo_camera_rounded,
                          etiket: l10n.kaynakKamera,
                          renk: UygulamaRenkleri.anaRenk,
                          onTap:
                              () => Navigator.pop(context, ImageSource.camera),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _KaynakButonu(
                          ikon: Icons.photo_library_rounded,
                          etiket: l10n.kaynakGaleri,
                          renk: UygulamaRenkleri.vurguRenk,
                          onTap:
                              () => Navigator.pop(context, ImageSource.gallery),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }
}

class _KaynakButonu extends StatelessWidget {
  final IconData ikon;
  final String etiket;
  final Color renk;
  final VoidCallback onTap;

  const _KaynakButonu({
    required this.ikon,
    required this.etiket,
    required this.renk,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.yuzeyAcikRengi,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.lgRadius,
        side: BorderSide(color: context.cizgiRengi),
      ),
      child: InkWell(
        borderRadius: AppRadius.lgRadius,
        onTap: () {
          Haptik.selectionClick();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
          child: Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: renk.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(ikon, color: renk, size: 26),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                etiket,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.metinBirincil,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
