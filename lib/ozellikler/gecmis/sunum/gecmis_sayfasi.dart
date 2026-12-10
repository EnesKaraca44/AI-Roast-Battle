import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hive/hive.dart';
import 'package:share_plus/share_plus.dart';
import '../../../cekirdek/sabitler/metinler.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/servisler/gecmis_servisi.dart';
import '../../../cekirdek/servisler/servis_kayit.dart';
import '../../../cekirdek/tasarim/app_buton.dart';
import '../../../cekirdek/tasarim/arka_plan.dart';
import '../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../cekirdek/tasarim/bos_ekran.dart';
import '../../../cekirdek/tasarim/cam_kart_v2.dart';
import '../../../cekirdek/tasarim/durum_banner.dart';
import '../../../cekirdek/tasarim/haptik.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../../kapsayici/sunum/ana_kapsayici_sayfa.dart';
import '../../roast/veri/roast_model.dart';

String _zamanFormat(DateTime tarih, AppLocalizations l10n) {
  final fark = DateTime.now().difference(tarih);
  if (fark.inMinutes < 1) return l10n.gecmisAzOnce;
  if (fark.inMinutes < 60) return l10n.gecmisDakikaOnce(fark.inMinutes);
  if (fark.inHours < 24) return l10n.gecmisSaatOnce(fark.inHours);
  if (fark.inDays < 7) return l10n.gecmisGunOnce(fark.inDays);
  String iki(int n) => n.toString().padLeft(2, '0');
  return '${iki(tarih.day)}.${iki(tarih.month)}.${tarih.year}';
}

class GecmisSayfasi extends StatefulWidget {
  const GecmisSayfasi({super.key});

  @override
  State<GecmisSayfasi> createState() => _GecmisSayfasiState();
}

class _GecmisSayfasiState extends State<GecmisSayfasi> {
  final GecmisServisi _servis = servisBulucu<GecmisServisi>();
  final TextEditingController _aramaKontrol = TextEditingController();
  String _arama = '';
  bool _sadeceFavoriler = false;

  /// Kaydırılarak silinen kayıtlar; Dismissible'ın ağaçtan anında
  /// çıkması için kalıcı silme tamamlanmadan önce gizlenir.
  final Set<String> _gizlenen = {};

  @override
  void dispose() {
    _aramaKontrol.dispose();
    super.dispose();
  }

  List<RoastModel> _filtrele(List<RoastModel> tum) {
    final q = _arama.trim().toLowerCase();
    return tum.where((r) {
      if (_gizlenen.contains(r.id)) return false;
      if (_sadeceFavoriler && !r.favori) return false;
      if (q.isEmpty) return true;
      return r.metin.toLowerCase().contains(q) ||
          r.karakter.toLowerCase().contains(q);
    }).toList();
  }

  void _gecmisiTemizle() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder:
          (ctx) => AlertDialog(
            icon: const Icon(
              Icons.delete_sweep_rounded,
              color: UygulamaRenkleri.hata,
              size: 32,
            ),
            title: Text(l10n.gecmisTemizleBaslik),
            content: Text(
              l10n.gecmisTemizleAciklama,
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.iptal),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: UygulamaRenkleri.hata,
                ),
                onPressed: () async {
                  Navigator.pop(ctx);
                  await _servis.temizle();
                  if (mounted) {
                    DurumBanner.goster(
                      context,
                      mesaj: l10n.gecmisTemizlendi,
                      tip: DurumBannerTip.basari,
                    );
                  }
                },
                child: Text(l10n.gecmisTemizleOnay),
              ),
            ],
          ),
    );
  }

  Future<void> _sil(RoastModel roast) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _gizlenen.add(roast.id));
    await _servis.sil(roast.id);
    Haptik.mediumImpact();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.gecmisSilindi),
          margin: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            0,
            AppSpacing.md,
            96,
          ),
          action: SnackBarAction(
            label: l10n.gecmisGeriAl,
            onPressed: () async {
              await _servis.kaydet(roast);
              if (mounted) setState(() => _gizlenen.remove(roast.id));
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: AuroraArkaPlan(
        ustRenk: UygulamaRenkleri.neonPembe,
        yogunluk: 0.7,
        child: SafeArea(
          bottom: false,
          child: ValueListenableBuilder<Box>(
            valueListenable: _servis.dinleyici,
            builder:
                (context, _, __) => FutureBuilder<List<RoastModel>>(
                  future: _servis.tumGecmis(),
                  builder: (context, snap) {
                    if (!snap.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final tum = snap.data!;
                    final liste = _filtrele(tum);
                    return CustomScrollView(
                      physics: const BouncingScrollPhysics(),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      slivers: [
                        SliverToBoxAdapter(
                          child: SayfaBasligi(
                            baslik: l10n.gecmisBaslik,
                            altBaslik:
                                tum.isEmpty
                                    ? null
                                    : l10n.gecmisAltBaslik(tum.length),
                            aksiyonlar: [
                              if (tum.isNotEmpty)
                                YuvarlakIkonButon(
                                  ikon: Icons.delete_sweep_outlined,
                                  ipucu: l10n.gecmisTemizleBaslik,
                                  onTap: _gecmisiTemizle,
                                ),
                            ],
                          ),
                        ),
                        if (tum.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.altNavBosluk,
                              ),
                              child: BosEkran(
                                ikon: Icons.history_rounded,
                                renk: UygulamaRenkleri.neonPembe,
                                baslik: l10n.gecmisBosBaslik,
                                aciklama: l10n.gecmisBosAciklama,
                                aksiyon: SizedBox(
                                  width: 220,
                                  child: AppButon(
                                    metin: l10n.gecmisHemenBasla,
                                    ikon: Icons.local_fire_department_rounded,
                                    onTap:
                                        () => AnaKapsayiciSayfa.sekmeyeGit(
                                          context,
                                          0,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        else ...[
                          SliverToBoxAdapter(child: _filtreAlani(l10n, tum)),
                          if (liste.isEmpty)
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.altNavBosluk,
                                ),
                                child: BosEkran(
                                  ikon: Icons.search_off_rounded,
                                  baslik: l10n.gecmisSonucYok,
                                ),
                              ),
                            )
                          else
                            SliverPadding(
                              padding: const EdgeInsets.fromLTRB(
                                AppSpacing.lg - 4,
                                AppSpacing.xs,
                                AppSpacing.lg - 4,
                                AppSpacing.altNavBosluk,
                              ),
                              sliver: SliverList.separated(
                                itemCount: liste.length,
                                separatorBuilder:
                                    (_, __) =>
                                        const SizedBox(height: AppSpacing.sm),
                                itemBuilder: (context, index) {
                                  final roast = liste[index];
                                  return _GecmisKarti(
                                    key: ValueKey(roast.id),
                                    roast: roast,
                                    index: index,
                                    onSil: () => _sil(roast),
                                    onFavori:
                                        () => _servis.favoriDegistir(roast.id),
                                  );
                                },
                              ),
                            ),
                        ],
                      ],
                    );
                  },
                ),
          ),
        ),
      ),
    );
  }

  Widget _filtreAlani(AppLocalizations l10n, List<RoastModel> tum) {
    final favoriSayisi = tum.where((r) => r.favori).length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg - 4,
        0,
        AppSpacing.lg - 4,
        AppSpacing.xs,
      ),
      child: Column(
        children: [
          TextField(
            controller: _aramaKontrol,
            onChanged: (v) => setState(() => _arama = v),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.gecmisAra,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon:
                  _arama.isEmpty
                      ? null
                      : IconButton(
                        icon: const Icon(Icons.close_rounded, size: 20),
                        onPressed: () {
                          _aramaKontrol.clear();
                          setState(() => _arama = '');
                        },
                      ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              ChoiceChip(
                label: Text(l10n.gecmisFiltreTumu),
                selected: !_sadeceFavoriler,
                onSelected: (_) => setState(() => _sadeceFavoriler = false),
              ),
              const SizedBox(width: AppSpacing.xs),
              ChoiceChip(
                avatar: Icon(
                  Icons.star_rounded,
                  size: 16,
                  color:
                      _sadeceFavoriler
                          ? UygulamaRenkleri.altin
                          : context.metinIkincil,
                ),
                label: Text('${l10n.gecmisFiltreFavoriler} ($favoriSayisi)'),
                selected: _sadeceFavoriler,
                onSelected: (_) => setState(() => _sadeceFavoriler = true),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GecmisKarti extends StatelessWidget {
  final RoastModel roast;
  final int index;
  final VoidCallback onSil;
  final VoidCallback onFavori;

  const _GecmisKarti({
    super.key,
    required this.roast,
    required this.index,
    required this.onSil,
    required this.onFavori,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ovgu = roast.mod == UygulamaMetinleri.modOvgulu;
    final modRenk =
        ovgu ? UygulamaRenkleri.vurguRenk : UygulamaRenkleri.anaRenkAcik;

    return Dismissible(
      key: ValueKey('dismiss_${roast.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onSil(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        decoration: BoxDecoration(
          color: UygulamaRenkleri.hata.withValues(alpha: 0.18),
          borderRadius: AppRadius.lgRadius,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.gecmisSil,
              style: const TextStyle(
                color: UygulamaRenkleri.hata,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            const Icon(Icons.delete_outline_rounded, color: UygulamaRenkleri.hata),
          ],
        ),
      ),
      child: CamKartV2(
        onTap: () {
          Haptik.selectionClick();
          _detayGoster(context);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                KarakterAvatar(
                  ikon: UygulamaMetinleri.karakterIkonu(roast.karakter),
                  renk: UygulamaMetinleri.karakterRengi(roast.karakter),
                  boyut: 36,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        roast.karakter,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        _zamanFormat(roast.tarih, l10n),
                        style: TextStyle(
                          fontSize: 12,
                          color: context.metinUcuncul,
                        ),
                      ),
                    ],
                  ),
                ),
                Rozet(metin: roast.mod, renk: modRenk),
                IconButton(
                  tooltip:
                      roast.favori
                          ? l10n.gecmisFavoriCikar
                          : l10n.gecmisFavoriEkle,
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    Haptik.selectionClick();
                    onFavori();
                  },
                  icon: AnimatedSwitcher(
                    duration: AppMotion.normal,
                    transitionBuilder:
                        (c, a) => ScaleTransition(scale: a, child: c),
                    child: Icon(
                      roast.favori
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      key: ValueKey(roast.favori),
                      color:
                          roast.favori
                              ? UygulamaRenkleri.altin
                              : context.metinUcuncul,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              roast.metin,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: context.metinBirincil.withValues(alpha: 0.9),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(
      delay: Duration(milliseconds: 40 * (index.clamp(0, 10))),
      duration: AppMotion.normal,
    );
  }

  void _detayGoster(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder:
          (sheetCtx) => DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.6,
            minChildSize: 0.4,
            maxChildSize: 0.92,
            builder:
                (_, controller) => ListView(
                  controller: controller,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg - 4,
                    0,
                    AppSpacing.lg - 4,
                    AppSpacing.xl,
                  ),
                  children: [
                    Row(
                      children: [
                        KarakterAvatar(
                          ikon: UygulamaMetinleri.karakterIkonu(roast.karakter),
                          renk: UygulamaMetinleri.karakterRengi(roast.karakter),
                          boyut: 48,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                roast.karakter,
                                style: Theme.of(sheetCtx).textTheme.titleLarge,
                              ),
                              Text(
                                '${roast.mod} · ${_zamanFormat(roast.tarih, l10n)}',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: sheetCtx.metinIkincil,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg - 4),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: sheetCtx.yuzeyAcikRengi,
                        borderRadius: AppRadius.lgRadius,
                      ),
                      child: SelectableText(
                        roast.metin,
                        style: const TextStyle(fontSize: 16.5, height: 1.6),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg - 4),
                    Row(
                      children: [
                        Expanded(
                          child: AppButon(
                            metin: l10n.gecmisKopyala,
                            ikon: Icons.copy_rounded,
                            stil: AppButonStil.ikincil,
                            yukseklik: 50,
                            onTap: () {
                              Clipboard.setData(
                                ClipboardData(text: roast.metin),
                              );
                              Navigator.pop(sheetCtx);
                              DurumBanner.goster(
                                context,
                                mesaj: l10n.gecmisPanoyaKopyalandi,
                                tip: DurumBannerTip.basari,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: AppButon(
                            metin: l10n.gecmisPaylas,
                            ikon: Icons.ios_share_rounded,
                            yukseklik: 50,
                            onTap: () {
                              SharePlus.instance.share(
                                ShareParams(
                                  text:
                                      '“${roast.metin}”\n— ${roast.karakter} · #KapakOlsun',
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppButon(
                      metin: l10n.gecmisSil,
                      ikon: Icons.delete_outline_rounded,
                      stil: AppButonStil.tehlike,
                      yukseklik: 50,
                      onTap: () {
                        Navigator.pop(sheetCtx);
                        onSil();
                      },
                    ),
                  ],
                ),
          ),
    );
  }
}
