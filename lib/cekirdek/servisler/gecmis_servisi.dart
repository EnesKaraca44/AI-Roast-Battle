import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../ozellikler/roast/veri/roast_model.dart';

class GecmisServisi {
  static const String _boxName = 'roast_gecmis';
  static const int _maxKayit = 50;

  final Box _box;

  GecmisServisi() : _box = Hive.box(_boxName);

  /// Geçmiş her değiştiğinde tetiklenir (ekleme, silme, favori).
  ValueListenable<Box> get dinleyici => _box.listenable();

  RoastModel _cevir(dynamic e) {
    if (e is String) {
      return RoastModel.fromJson(jsonDecode(e));
    }
    return RoastModel.fromJson(Map<String, dynamic>.from(e));
  }

  Future<List<RoastModel>> tumGecmis() async {
    final list = _box.values.toList();
    if (list.isEmpty) return [];
    final mapped = list.map(_cevir).toList();
    return mapped..sort((a, b) => b.tarih.compareTo(a.tarih));
  }

  Future<void> kaydet(RoastModel roast) async {
    await _box.add(roast.toJson());

    // Limit kontrolü: favoriler korunur, en eski favori olmayanlar silinir.
    while (_box.length > _maxKayit) {
      final silinecekAnahtar = _box.keys.firstWhere(
        (k) => !_cevir(_box.get(k)).favori,
        orElse: () => _box.keys.first,
      );
      await _box.delete(silinecekAnahtar);
    }
  }

  dynamic _anahtarBul(String id) {
    for (final k in _box.keys) {
      if (_cevir(_box.get(k)).id == id) return k;
    }
    return null;
  }

  Future<void> sil(String id) async {
    final anahtar = _anahtarBul(id);
    if (anahtar != null) await _box.delete(anahtar);
  }

  Future<RoastModel?> favoriDegistir(String id) async {
    final anahtar = _anahtarBul(id);
    if (anahtar == null) return null;
    final guncel = _cevir(_box.get(anahtar));
    final yeni = guncel.copyWith(favori: !guncel.favori);
    await _box.put(anahtar, yeni.toJson());
    return yeni;
  }

  Future<void> temizle() async {
    await _box.clear();
  }

  Future<int> get kayitSayisi async => _box.length;
}
