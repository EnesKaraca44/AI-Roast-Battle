import 'package:flutter/services.dart';
import '../is_mantigi/ayarlar_cubiti.dart';
import '../servisler/servis_kayit.dart';

/// Kullanıcının "Titreşim ve Haptik Geri Bildirim" ayarına saygı duyan
/// [HapticFeedback] sarmalayıcısı. Aynı metot adlarını kullanır.
abstract final class Haptik {
  static bool get _acik {
    try {
      if (!servisBulucu.isRegistered<AyarlarCubiti>()) return true;
      return servisBulucu<AyarlarCubiti>().state.titresimAcik;
    } catch (_) {
      return true;
    }
  }

  static void lightImpact() {
    if (_acik) HapticFeedback.lightImpact();
  }

  static void mediumImpact() {
    if (_acik) HapticFeedback.mediumImpact();
  }

  static void heavyImpact() {
    if (_acik) HapticFeedback.heavyImpact();
  }

  static void selectionClick() {
    if (_acik) HapticFeedback.selectionClick();
  }
}
