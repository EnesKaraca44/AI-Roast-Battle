import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../sabitler/renkler.dart';
import '../tasarim/tokenlar.dart';

/// Uygulamanın genel tema yapılandırmasını yöneten sınıf.
///
/// Tipografi: başlıklar için Space Grotesk (karakterli, teknik),
/// gövde metni için Plus Jakarta Sans (yüksek okunabilirlik).
class UygulamaTemasi {
  static ThemeData get karanlikTema => _olustur(Brightness.dark);
  static ThemeData get aydinlikTema => _olustur(Brightness.light);

  static TextStyle baslikFontu({
    double? fontSize,
    FontWeight fontWeight = FontWeight.w700,
    Color? color,
    double? letterSpacing,
    double? height,
  }) => GoogleFonts.spaceGrotesk(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    letterSpacing: letterSpacing,
    height: height,
  );

  static ThemeData _olustur(Brightness parlaklik) {
    final karanlik = parlaklik == Brightness.dark;

    final arkaPlan =
        karanlik ? UygulamaRenkleri.arkaPlan : UygulamaRenkleri.acikArkaPlan;
    final yuzey =
        karanlik ? UygulamaRenkleri.yuzey : UygulamaRenkleri.acikYuzey;
    final yuzeyAcik =
        karanlik ? UygulamaRenkleri.yuzeyAcik : UygulamaRenkleri.acikYuzeyAcik;
    final cizgi =
        karanlik ? UygulamaRenkleri.cizgi : UygulamaRenkleri.acikCizgi;
    final metin =
        karanlik
            ? UygulamaRenkleri.metinBirincil
            : UygulamaRenkleri.acikMetinBirincil;
    final metinIkincil =
        karanlik
            ? UygulamaRenkleri.metinIkincil
            : UygulamaRenkleri.acikMetinIkincil;

    final renkSemasi = ColorScheme.fromSeed(
      seedColor: UygulamaRenkleri.anaRenk,
      brightness: parlaklik,
    ).copyWith(
      primary: UygulamaRenkleri.anaRenk,
      onPrimary: Colors.white,
      secondary: UygulamaRenkleri.vurguRenk,
      onSecondary: const Color(0xFF04232A),
      tertiary: UygulamaRenkleri.neonPembe,
      error: UygulamaRenkleri.hata,
      surface: yuzey,
      onSurface: metin,
      onSurfaceVariant: metinIkincil,
      surfaceContainerLowest: arkaPlan,
      surfaceContainerLow: yuzey,
      surfaceContainer: yuzeyAcik,
      surfaceContainerHigh: yuzeyAcik,
      surfaceContainerHighest:
          karanlik ? UygulamaRenkleri.yuzeyUst : const Color(0xFFE6E6EE),
      outline: cizgi,
      outlineVariant: cizgi,
    );

    final temelMetin = GoogleFonts.plusJakartaSansTextTheme(
      karanlik ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
    ).apply(bodyColor: metin, displayColor: metin);

    TextStyle baslik(double boyut, {FontWeight agirlik = FontWeight.w700}) =>
        baslikFontu(
          fontSize: boyut,
          fontWeight: agirlik,
          color: metin,
          letterSpacing: -0.5,
          height: 1.15,
        );

    final metinTemasi = temelMetin.copyWith(
      displayLarge: baslik(40),
      displayMedium: baslik(32),
      displaySmall: baslik(28),
      headlineLarge: baslik(28),
      headlineMedium: baslik(24),
      headlineSmall: baslik(20),
      titleLarge: baslik(18),
      titleMedium: temelMetin.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),
      titleSmall: temelMetin.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
      bodyLarge: temelMetin.bodyLarge?.copyWith(fontSize: 16, height: 1.5),
      bodyMedium: temelMetin.bodyMedium?.copyWith(fontSize: 14, height: 1.45),
      bodySmall: temelMetin.bodySmall?.copyWith(
        fontSize: 12,
        color: metinIkincil,
      ),
      labelLarge: temelMetin.labelLarge?.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 15,
        letterSpacing: 0.2,
      ),
      labelMedium: temelMetin.labelMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: metinIkincil,
      ),
      labelSmall: temelMetin.labelSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
        color: metinIkincil,
      ),
    );

    final butonSekli = RoundedRectangleBorder(borderRadius: AppRadius.mdRadius);
    final butonMetni = GoogleFonts.plusJakartaSans(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: parlaklik,
      colorScheme: renkSemasi,
      scaffoldBackgroundColor: arkaPlan,
      canvasColor: arkaPlan,
      dividerColor: cizgi,
      textTheme: metinTemasi,
      splashFactory: InkSparkle.splashFactory,
      iconTheme: IconThemeData(color: metin, size: 22),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        // İçerik altına kaydığında başlık okunaklı kalsın diye yarı opak zemin.
        backgroundColor: WidgetStateColor.resolveWith(
          (s) =>
              s.contains(WidgetState.scrolledUnder)
                  ? arkaPlan.withValues(alpha: 0.94)
                  : Colors.transparent,
        ),
        surfaceTintColor: Colors.transparent,
        foregroundColor: metin,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: baslikFontu(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: metin,
        ),
        systemOverlayStyle:
            karanlik
                ? SystemUiOverlayStyle.light.copyWith(
                  statusBarColor: Colors.transparent,
                )
                : SystemUiOverlayStyle.dark.copyWith(
                  statusBarColor: Colors.transparent,
                ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: UygulamaRenkleri.anaRenk,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(64, 52),
          shape: butonSekli,
          textStyle: butonMetni,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: UygulamaRenkleri.anaRenk,
          foregroundColor: Colors.white,
          minimumSize: const Size(64, 48),
          shape: butonSekli,
          textStyle: butonMetni,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: metin,
          minimumSize: const Size(64, 48),
          side: BorderSide(color: cizgi, width: 1.2),
          shape: butonSekli,
          textStyle: butonMetni,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor:
              karanlik
                  ? UygulamaRenkleri.anaRenkAcik
                  : UygulamaRenkleri.anaRenk,
          shape: butonSekli,
          textStyle: butonMetni,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: metin),
      ),
      cardTheme: CardTheme(
        color: yuzey,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.lgRadius,
          side: BorderSide(color: cizgi),
        ),
      ),
      dialogTheme: DialogTheme(
        backgroundColor: yuzey,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.xlRadius,
          side: BorderSide(color: cizgi),
        ),
        titleTextStyle: baslikFontu(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: metin,
        ),
        contentTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          height: 1.5,
          color: metinIkincil,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: yuzey,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: yuzey,
        showDragHandle: true,
        dragHandleColor: metinIkincil.withValues(alpha: 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: yuzeyAcik,
        hintStyle: GoogleFonts.plusJakartaSans(
          color: metinIkincil.withValues(alpha: 0.8),
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.plusJakartaSans(color: metinIkincil),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md - 2,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.mdRadius,
          borderSide: BorderSide(color: cizgi),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdRadius,
          borderSide: BorderSide(color: cizgi),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdRadius,
          borderSide: const BorderSide(
            color: UygulamaRenkleri.anaRenk,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdRadius,
          borderSide: const BorderSide(color: UygulamaRenkleri.hata),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.white : metinIkincil,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected)
                  ? UygulamaRenkleri.anaRenk
                  : yuzeyAcik,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.transparent : cizgi,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected)
                  ? UygulamaRenkleri.anaRenk
                  : Colors.transparent,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide(color: metinIkincil, width: 1.5),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: yuzeyAcik,
        selectedColor: UygulamaRenkleri.anaRenk.withValues(alpha: 0.18),
        side: BorderSide(color: cizgi),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.tamRadius),
        labelStyle: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: metin,
        ),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: metinIkincil,
        textColor: metin,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: metin,
        ),
        subtitleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 12.5,
          color: metinIkincil,
        ),
      ),
      dividerTheme: DividerThemeData(color: cizgi, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: UygulamaRenkleri.anaRenk,
        linearTrackColor: yuzeyAcik,
        circularTrackColor: Colors.transparent,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            karanlik
                ? UygulamaRenkleri.yuzeyUst
                : UygulamaRenkleri.acikMetinBirincil,
        contentTextStyle: GoogleFonts.plusJakartaSans(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        actionTextColor: UygulamaRenkleri.anaRenkAcik,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color:
              karanlik
                  ? UygulamaRenkleri.yuzeyUst
                  : UygulamaRenkleri.acikMetinBirincil,
          borderRadius: AppRadius.smRadius,
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: UygulamaRenkleri.anaRenk,
        selectionColor: UygulamaRenkleri.anaRenk.withValues(alpha: 0.3),
        selectionHandleColor: UygulamaRenkleri.anaRenk,
      ),
    );
  }
}
