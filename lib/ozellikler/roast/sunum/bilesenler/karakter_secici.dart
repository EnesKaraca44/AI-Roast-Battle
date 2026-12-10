import 'package:flutter/material.dart';
import '../../../../cekirdek/sabitler/metinler.dart';
import '../../../../cekirdek/sabitler/renkler.dart';
import '../../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../../cekirdek/tasarim/haptik.dart';
import '../../../../cekirdek/tasarim/tokenlar.dart';
import '../../../../l10n/app_localizations.dart';

/// Tüm hakemleri aranabilir bir ızgarada gösteren alt sayfa.
/// Seçilen karakterin adını döndürür (vazgeçilirse `null`).
Future<String?> karakterSeciciGoster(
  BuildContext context, {
  String? secili,
  String? baslik,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder:
        (_) => _KarakterSeciciIcerik(
          secili: secili,
          baslik: baslik ?? AppLocalizations.of(context)!.anaStiliniSec,
        ),
  );
}

class _KarakterSeciciIcerik extends StatefulWidget {
  final String? secili;
  final String baslik;
  const _KarakterSeciciIcerik({required this.secili, required this.baslik});

  @override
  State<_KarakterSeciciIcerik> createState() => _KarakterSeciciIcerikState();
}

class _KarakterSeciciIcerikState extends State<_KarakterSeciciIcerik> {
  String _arama = '';

  List<String> get _filtreli {
    final q = _arama.trim().toLowerCase();
    if (q.isEmpty) return UygulamaMetinleri.tumKarakterler;
    return UygulamaMetinleri.tumKarakterler
        .where((k) => k.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final liste = _filtreli;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder:
          (context, kaydirma) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg - 4,
                    0,
                    AppSpacing.lg - 4,
                    AppSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.baslik,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        onChanged: (v) => setState(() => _arama = v),
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: l10n.anaHakemAra,
                          prefixIcon: const Icon(Icons.search_rounded),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child:
                      liste.isEmpty
                          ? Center(
                            child: Text(
                              l10n.anaHakemBulunamadi,
                              style: TextStyle(color: context.metinIkincil),
                            ),
                          )
                          : GridView.builder(
                            controller: kaydirma,
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.lg - 4,
                              AppSpacing.xs,
                              AppSpacing.lg - 4,
                              AppSpacing.xl,
                            ),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  mainAxisSpacing: AppSpacing.sm,
                                  crossAxisSpacing: AppSpacing.sm,
                                  childAspectRatio: 0.82,
                                ),
                            itemCount: liste.length,
                            itemBuilder: (context, i) {
                              final k = liste[i];
                              return KarakterKarti(
                                isim: k,
                                secili: k == widget.secili,
                                onTap: () {
                                  Haptik.selectionClick();
                                  Navigator.pop(context, k);
                                },
                              );
                            },
                          ),
                ),
              ],
            ),
          ),
    );
  }
}

/// Hakem kartı: avatar + isim. Karusel ve ızgarada ortak kullanılır.
class KarakterKarti extends StatelessWidget {
  final String isim;
  final bool secili;
  final VoidCallback onTap;
  final double? genislik;

  const KarakterKarti({
    super.key,
    required this.isim,
    required this.secili,
    required this.onTap,
    this.genislik,
  });

  @override
  Widget build(BuildContext context) {
    final renk = UygulamaMetinleri.karakterRengi(isim);
    final vurgu =
        renk == Colors.white ? UygulamaRenkleri.anaRenkAcik : renk;

    return Semantics(
      button: true,
      selected: secili,
      label: isim,
      child: AnimatedContainer(
        duration: AppMotion.normal,
        curve: AppMotion.standart,
        width: genislik,
        decoration: BoxDecoration(
          color:
              secili
                  ? vurgu.withValues(alpha: context.karanlikMi ? 0.14 : 0.10)
                  : context.yuzeyRengi,
          borderRadius: AppRadius.lgRadius,
          border: Border.all(
            color: secili ? vurgu.withValues(alpha: 0.8) : context.cizgiRengi,
            width: secili ? 1.6 : 1,
          ),
          boxShadow:
              secili
                  ? AppShadow.parilti(vurgu, guc: 0.5)
                  : AppShadow.yumusak(context),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: AppRadius.lgRadius,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xs,
                vertical: AppSpacing.sm,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedScale(
                        scale: secili ? 1.06 : 1,
                        duration: AppMotion.normal,
                        curve: AppMotion.bouncy,
                        child: KarakterAvatar(
                          ikon: UygulamaMetinleri.karakterIkonu(isim),
                          renk: renk,
                          boyut: 52,
                        ),
                      ),
                      if (secili)
                        Positioned(
                          right: -4,
                          bottom: -2,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: vurgu,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.yuzeyRengi,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              size: 12,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    isim,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color:
                          secili ? context.metinBirincil : context.metinIkincil,
                      fontWeight: secili ? FontWeight.w700 : FontWeight.w600,
                      fontSize: 12.5,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
