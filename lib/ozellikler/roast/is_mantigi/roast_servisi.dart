import 'dart:io';
import '../../../cekirdek/sabitler/tipler.dart';
import '../veri/savas_model.dart';

/// Roast servislerinin fırlattığı sınıflandırılmış hata.
///
/// [tip] kullanıcıya gösterilecek mesajı belirler; [detay] yalnızca
/// loglama/teşhis içindir ve kullanıcıya gösterilmez.
class RoastServisHatasi implements Exception {
  final RoastHataTipi tip;
  final String detay;

  const RoastServisHatasi(this.tip, this.detay);

  @override
  String toString() => 'RoastServisHatasi(${tip.name}): $detay';
}

abstract class RoastServisi {
  Stream<String> roastUret({
    required File fotograf,
    required String karakter,
    required String mod,
    String? ozelPrompt,
    String? kisiYakinligi,
    String? sinirBozucuOzellik,
    String? sir,
  });

  Future<SavasModel> savasUret({
    required File fotograf1,
    required File fotograf2,
    required String karakter,
    String? ozelPrompt,
  });
}
