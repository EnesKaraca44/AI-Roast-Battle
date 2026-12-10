import 'package:flutter/widgets.dart';

/// Dart'ın `toUpperCase()` metodu dile duyarlı değildir: Türkçede
/// "i" → "I" yapar ("İstersin" → "ISTERSIN"). Bu yardımcılar Türkçe
/// büyük/küçük harf kurallarını doğru uygular.
extension TurkceMetin on String {
  /// Türkçe kurallarla büyük harfe çevirir (i → İ, ı → I).
  String turkceBuyukHarf() =>
      replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();

  /// Uygulamanın o anki diline göre büyük harfe çevirir.
  String buyukHarf(BuildContext context) {
    final dil = Localizations.maybeLocaleOf(context)?.languageCode;
    return dil == 'en' ? toUpperCase() : turkceBuyukHarf();
  }
}
