import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AyarlarState extends Equatable {
  final bool simulasyonModu;
  final ThemeMode temaModu;
  final bool bildirimAcik;
  final bool titresimAcik;
  final String dilSecimi;

  const AyarlarState({
    required this.simulasyonModu,
    required this.temaModu,
    required this.bildirimAcik,
    required this.titresimAcik,
    required this.dilSecimi,
  });

  /// Geriye dönük uyumluluk: açıkça aydınlık seçilmediyse karanlık sayılır.
  bool get karanlikTema => temaModu != ThemeMode.light;

  @override
  List<Object?> get props => [
    simulasyonModu,
    temaModu,
    bildirimAcik,
    titresimAcik,
    dilSecimi,
  ];

  AyarlarState copyWith({
    bool? simulasyonModu,
    ThemeMode? temaModu,
    bool? bildirimAcik,
    bool? titresimAcik,
    String? dilSecimi,
  }) {
    return AyarlarState(
      simulasyonModu: simulasyonModu ?? this.simulasyonModu,
      temaModu: temaModu ?? this.temaModu,
      bildirimAcik: bildirimAcik ?? this.bildirimAcik,
      titresimAcik: titresimAcik ?? this.titresimAcik,
      dilSecimi: dilSecimi ?? this.dilSecimi,
    );
  }
}

class AyarlarCubiti extends Cubit<AyarlarState> {
  final SharedPreferences _prefs;
  static const String _simKey = 'simulasyon_modu';
  static const String _temaKey = 'karanlik_tema';
  static const String _temaModuKey = 'tema_modu';
  static const String _bildirimKey = 'bildirim_acik';
  static const String _titresimKey = 'titresim_acik';
  static const String _dilKey = 'dil_secimi';

  AyarlarCubiti(this._prefs) : super(_oku(_prefs));

  static AyarlarState _oku(SharedPreferences prefs) => AyarlarState(
    simulasyonModu: prefs.getBool(_simKey) ?? false,
    temaModu: _temaModuOku(prefs),
    bildirimAcik: prefs.getBool(_bildirimKey) ?? true,
    titresimAcik: prefs.getBool(_titresimKey) ?? true,
    dilSecimi: prefs.getString(_dilKey) ?? 'tr',
  );

  static ThemeMode _temaModuOku(SharedPreferences prefs) {
    switch (prefs.getString(_temaModuKey)) {
      case 'system':
        return ThemeMode.system;
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
    }
    // Eski sürümden kalan bool ayarı
    final eski = prefs.getBool(_temaKey);
    if (eski == false) return ThemeMode.light;
    return ThemeMode.dark;
  }

  void simulasyonModuDegistir(bool deger) {
    _prefs.setBool(_simKey, deger);
    emit(state.copyWith(simulasyonModu: deger));
  }

  void temaModuDegistir(ThemeMode mod) {
    _prefs.setString(_temaModuKey, mod.name);
    _prefs.setBool(_temaKey, mod != ThemeMode.light);
    emit(state.copyWith(temaModu: mod));
  }

  /// Geriye dönük uyumluluk.
  void temaDegistir(bool karanlik) =>
      temaModuDegistir(karanlik ? ThemeMode.dark : ThemeMode.light);

  void bildirimDegistir(bool deger) {
    _prefs.setBool(_bildirimKey, deger);
    emit(state.copyWith(bildirimAcik: deger));
  }

  void titresimDegistir(bool deger) {
    _prefs.setBool(_titresimKey, deger);
    emit(state.copyWith(titresimAcik: deger));
  }

  void dilDegistir(String deger) {
    _prefs.setString(_dilKey, deger);
    emit(state.copyWith(dilSecimi: deger));
  }

  /// Kalıcı depolama temizlendikten sonra durumu varsayılanlara çeker.
  void yenidenYukle() => emit(_oku(_prefs));
}
