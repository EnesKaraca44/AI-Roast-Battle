import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cekirdek/bilesenler/yukleme_iskeleti.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/tasarim/app_buton.dart';
import '../../../cekirdek/tasarim/arka_plan.dart';
import '../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../cekirdek/tasarim/bos_ekran.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';
import '../../../l10n/app_localizations.dart';
import '../../kapsayici/sunum/ana_kapsayici_sayfa.dart';
import '../is_mantigi/vitrin_cubiti.dart';
import '../is_mantigi/vitrin_durum.dart';
import 'bilesenler/vitrin_karti.dart';

class VitrinSayfasi extends StatefulWidget {
  const VitrinSayfasi({super.key});

  @override
  State<VitrinSayfasi> createState() => _VitrinSayfasiState();
}

class _VitrinSayfasiState extends State<VitrinSayfasi> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 400) {
      context.read<VitrinCubiti>().dahaFazlaYukle();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<VitrinCubiti>();

    return Scaffold(
      body: AuroraArkaPlan(
        ustRenk: UygulamaRenkleri.altin,
        yogunluk: 0.6,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SayfaBasligi(
                baslik: l10n.vitrinBaslik,
                altBaslik: l10n.vitrinAltBaslik,
                aksiyonlar: [
                  YuvarlakIkonButon(
                    ikon: Icons.refresh_rounded,
                    ipucu: l10n.vitrinAkisiYenile,
                    onTap: cubit.akisiYukle,
                  ),
                ],
              ),
              Expanded(
                child: BlocBuilder<VitrinCubiti, VitrinDurum>(
                  // Paylaşım akışındaki ara durumlar (ve paylaşım hatası)
                  // akışı ekrandan silmesin.
                  buildWhen:
                      (onceki, s) =>
                          s is VitrinYukleniyor ||
                          s is VitrinBasarili ||
                          (s is VitrinHata && onceki is! VitrinPaylasiliyor),
                  builder: (context, state) {
                    if (state is VitrinBasarili) {
                      if (state.akis.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppSpacing.altNavBosluk,
                          ),
                          child: BosEkran(
                            ikon: Icons.emoji_events_outlined,
                            renk: UygulamaRenkleri.altin,
                            baslik: l10n.vitrinBosBaslik,
                            aciklama: l10n.vitrinBosAciklama,
                            aksiyon: SizedBox(
                              width: 240,
                              child: AppButon(
                                metin: l10n.vitrinBosAksiyon,
                                ikon: Icons.local_fire_department_rounded,
                                onTap:
                                    () => AnaKapsayiciSayfa.sekmeyeGit(
                                      context,
                                      0,
                                    ),
                              ),
                            ),
                          ),
                        );
                      }
                      return RefreshIndicator(
                        onRefresh: cubit.akisiYukle,
                        child: ListView.separated(
                          controller: _scrollController,
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg - 4,
                            AppSpacing.xs,
                            AppSpacing.lg - 4,
                            AppSpacing.altNavBosluk,
                          ),
                          itemCount:
                              state.akis.length + (state.dahaFazlaVar ? 1 : 0),
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          separatorBuilder:
                              (_, __) => const SizedBox(height: AppSpacing.md),
                          itemBuilder: (context, index) {
                            if (index == state.akis.length) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: AppSpacing.lg,
                                ),
                                child: Center(
                                  child: SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                                ),
                              );
                            }
                            return VitrinKarti(gonderi: state.akis[index])
                                .animate()
                                .fadeIn(delay: (index % 6 * 60).ms)
                                .slideY(begin: 0.05);
                          },
                        ),
                      );
                    } else if (state is VitrinHata) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.altNavBosluk,
                        ),
                        child: BosEkran(
                          ikon: Icons.cloud_off_rounded,
                          renk: UygulamaRenkleri.hata,
                          baslik: l10n.vitrinHataBaslik,
                          aciklama: state.mesaj,
                          aksiyon: SizedBox(
                            width: 200,
                            child: AppButon(
                              metin: l10n.vitrinTekrarDene,
                              ikon: Icons.refresh_rounded,
                              stil: AppButonStil.ikincil,
                              onTap: cubit.akisiYukle,
                            ),
                          ),
                        ),
                      );
                    }
                    return const _IskeletListe();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IskeletListe extends StatelessWidget {
  const _IskeletListe();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg - 4,
        AppSpacing.xs,
        AppSpacing.lg - 4,
        0,
      ),
      itemCount: 3,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder:
          (_, __) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  YuklemeIskeleti(
                    genislik: 40,
                    yukseklik: 40,
                    kenarYaricap: 20,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  YuklemeIskeleti(genislik: 140, yukseklik: 14),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              YuklemeIskeleti(
                genislik: double.infinity,
                yukseklik: 220,
                kenarYaricap: AppRadius.lg,
              ),
            ],
          ),
    );
  }
}
