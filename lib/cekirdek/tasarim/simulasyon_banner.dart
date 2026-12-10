import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../sabitler/renkler.dart';
import '../is_mantigi/ayarlar_cubiti.dart';
import '../../l10n/app_localizations.dart';

/// Simülasyon modu açıkken ekranın üstünde görünen ince bilgi şeridi.
class SimulasyonBanner extends StatelessWidget {
  const SimulasyonBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final aktif = context.select<AyarlarCubiti, bool>(
      (c) => c.state.simulasyonModu,
    );
    if (!aktif) return const SizedBox.shrink();

    final metin =
        AppLocalizations.of(context)?.simulasyonBanner ??
        'Simülasyon modu · örnek yanıtlar';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        color: UygulamaRenkleri.uyari.withValues(alpha: 0.14),
        border: Border(
          bottom: BorderSide(
            color: UygulamaRenkleri.uyari.withValues(alpha: 0.3),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.science_outlined,
            color: UygulamaRenkleri.uyari,
            size: 14,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              metin,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: UygulamaRenkleri.uyari,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
