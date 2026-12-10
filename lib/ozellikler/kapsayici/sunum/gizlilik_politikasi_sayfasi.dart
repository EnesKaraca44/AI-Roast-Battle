import 'package:flutter/material.dart';
import '../../../cekirdek/sabitler/renkler.dart';
import '../../../cekirdek/tasarim/bolum_basligi.dart';
import '../../../cekirdek/tasarim/tokenlar.dart';

class GizlilikPolitikasiSayfasi extends StatelessWidget {
  const GizlilikPolitikasiSayfasi({super.key});

  /// PRIVACY_POLICY.md ile aynı tutulmalıdır. Metin değiştiğinde güncelleyin.
  static const String _sonGuncelleme = '17.04.2026';

  static const _maddeler = <(IconData, String, String)>[
    (
      Icons.photo_camera_outlined,
      'Veri Toplama ve Kullanımı',
      'Kapak Olsun uygulaması, size daha iyi bir deneyim sunmak için sadece gerekli olan verileri toplar. Yüklediğiniz fotoğraflar yalnızca anlık analiz amacıyla yapay zeka servisine (Gemini API vb.) iletilir ve sunucularımızda kalıcı olarak saklanmaz.',
    ),
    (
      Icons.auto_awesome_outlined,
      'Yapay Zeka (AI) Etkileşimi',
      "Uygulama içerisindeki 'Kapak' ve 'Yücelt' metinleri tamamen yapay zeka tarafından üretilmektedir. Üretilen içeriklerin mizah, eğlence ve hiciv amaçlı olduğunu kabul edersiniz. Kapak Olsun, bu içeriklerin doğruluğu veya uygunluğu konusunda yasal sorumluluk kabul etmez.",
    ),
    (
      Icons.phone_android_rounded,
      'Cihaz İçi Veriler',
      "Geçmişiniz, kullandığınız haklar ve uygulama içi tercihleriniz (Dil, Tema) sadece kendi cihazınızda (lokal olarak) saklanır. İstediğiniz zaman 'Verileri Sıfırla' seçeneği ile bu verileri cihazınızdan silebilirsiniz.",
    ),
    (
      Icons.science_outlined,
      'Simülasyon Modu',
      'Simülasyon modunda yapılan işlemler için dış servislere veri gönderilmez. Sadece uygulama içindeki varsayılan (sahte) verilerle çalışır.',
    ),
    (
      Icons.shield_outlined,
      'Yaş Sınırı ve Sorumluluk',
      'Uygulama, hiciv ve eğlence amaçlıdır. Kullanıcıların üretilen içerikleri başka şahıslara karşı zorbalık, hakaret veya kötü niyetli eylemlerde kullanması yasaktır. 13 yaşından küçük kullanıcıların ebeveyn gözetiminde kullanması tavsiye edilir.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gizlilik Politikası')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg - 4,
          AppSpacing.xs,
          AppSpacing.lg - 4,
          AppSpacing.xxl,
        ),
        physics: const BouncingScrollPhysics(),
        children: [
          Text(
            'Gizlilik Politikası ve Kullanım Koşulları',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          const Align(
            alignment: Alignment.centerLeft,
            child: Rozet(
              metin: 'Son güncelleme: $_sonGuncelleme',
              renk: UygulamaRenkleri.anaRenk,
              ikon: Icons.update_rounded,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          for (var i = 0; i < _maddeler.length; i++)
            _Madde(
              no: i + 1,
              ikon: _maddeler[i].$1,
              baslik: _maddeler[i].$2,
              icerik: _maddeler[i].$3,
            ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: UygulamaRenkleri.anaRenk.withValues(alpha: 0.08),
              borderRadius: AppRadius.mdRadius,
              border: Border.all(
                color: UygulamaRenkleri.anaRenk.withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 20,
                  color:
                      context.karanlikMi
                          ? UygulamaRenkleri.anaRenkAcik
                          : UygulamaRenkleri.anaRenk,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Bu uygulamayı kullanarak yukarıdaki şartları ve gizlilik politikasını kabul etmiş sayılırsınız.',
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.5,
                      color: context.metinIkincil,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Madde extends StatelessWidget {
  final int no;
  final IconData ikon;
  final String baslik;
  final String icerik;

  const _Madde({
    required this.no,
    required this.ikon,
    required this.baslik,
    required this.icerik,
  });

  @override
  Widget build(BuildContext context) {
    final vurgu =
        context.karanlikMi
            ? UygulamaRenkleri.anaRenkAcik
            : UygulamaRenkleri.anaRenk;
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: AppSpacing.kartPadding,
      decoration: BoxDecoration(
        color: context.yuzeyRengi,
        borderRadius: AppRadius.lgRadius,
        border: Border.all(color: context.cizgiRengi),
        boxShadow: AppShadow.yumusak(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: UygulamaRenkleri.anaRenk.withValues(alpha: 0.14),
                  borderRadius: AppRadius.smRadius,
                ),
                child: Icon(ikon, size: 19, color: vurgu),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  '$no. $baslik',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            icerik,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: context.metinIkincil,
            ),
          ),
        ],
      ),
    );
  }
}
