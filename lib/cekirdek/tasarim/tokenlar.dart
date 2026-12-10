import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  /// Sekme sayfalarının alt kısmında yüzen navigasyon çubuğu için boşluk.
  static const double altNavBosluk = 120;

  static const EdgeInsets sayfaPadding = EdgeInsets.symmetric(
    horizontal: lg - 4,
    vertical: md,
  );
  static const EdgeInsets kartPadding = EdgeInsets.all(md + 2);
}

abstract final class AppRadius {
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 22;
  static const double xl = 28;
  static const double tam = 999;

  static const BorderRadius smRadius = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdRadius = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgRadius = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlRadius = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius tamRadius = BorderRadius.all(Radius.circular(tam));
}

abstract final class AppShadow {
  static List<BoxShadow> parilti(Color renk, {double guc = 1}) => [
    BoxShadow(
      color: renk.withValues(alpha: 0.35 * guc),
      blurRadius: 28,
      spreadRadius: -8,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> yumusak(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? const []
          : [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ];
}

abstract final class AppMotion {
  static const Duration hizli = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 280);
  static const Duration yavas = Duration(milliseconds: 450);
  static const Duration cokYavas = Duration(milliseconds: 800);

  static const Curve standart = Curves.easeOutCubic;
  static const Curve giris = Curves.easeOut;
  static const Curve cikis = Curves.easeIn;
  static const Curve bouncy = Curves.easeOutBack;
}
