import 'package:flutter/material.dart';
import '../../../../cekirdek/sabitler/renkler.dart';
import '../../../../cekirdek/tasarim/tokenlar.dart';
import '../../../../l10n/app_localizations.dart';

/// Vitrine gönderme onayı. Paylaşan adını döndürür; vazgeçilirse `null`.
Future<String?> vitrinPaylasimDialoguGoster(
  BuildContext context, {
  required String aciklama,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _VitrinPaylasimDialogu(aciklama: aciklama),
  );
}

class _VitrinPaylasimDialogu extends StatefulWidget {
  final String aciklama;
  const _VitrinPaylasimDialogu({required this.aciklama});

  @override
  State<_VitrinPaylasimDialogu> createState() => _VitrinPaylasimDialoguState();
}

class _VitrinPaylasimDialoguState extends State<_VitrinPaylasimDialogu> {
  final _ad = TextEditingController();
  bool _anonim = true;

  @override
  void dispose() {
    _ad.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: UygulamaRenkleri.altin.withValues(alpha: 0.15),
        ),
        child: const Icon(
          Icons.emoji_events_rounded,
          color: UygulamaRenkleri.altin,
          size: 30,
        ),
      ),
      title: Text(l10n.sonucVitrineGonderBaslik),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.aciklama, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.md),
          Container(
            decoration: BoxDecoration(
              color: context.yuzeyAcikRengi,
              borderRadius: AppRadius.mdRadius,
            ),
            child: SwitchListTile(
              value: _anonim,
              onChanged: (v) => setState(() => _anonim = v),
              title: Text(l10n.sonucAnonimPaylas),
              secondary: const Icon(Icons.visibility_off_outlined),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
            ),
          ),
          AnimatedSize(
            duration: AppMotion.normal,
            curve: AppMotion.standart,
            child:
                _anonim
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.sm),
                      child: TextField(
                        controller: _ad,
                        maxLength: 30,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: l10n.sonucIsim,
                          hintText: l10n.sonucIsimOrnek,
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                        ),
                      ),
                    ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.iptal),
        ),
        FilledButton(
          onPressed: () {
            final ad = _ad.text.trim();
            Navigator.pop(
              context,
              _anonim
                  ? l10n.sonucAnonimRoaster
                  : (ad.isEmpty ? l10n.sonucIsimsiz : ad),
            );
          },
          child: Text(l10n.sonucPaylas),
        ),
      ],
    );
  }
}
