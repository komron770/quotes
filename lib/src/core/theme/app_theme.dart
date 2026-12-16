import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Sokin (skromniy) ranglar to'plami. Har bir ekranda ishlatiladi.
class AppPalette extends ThemeExtension<AppPalette> {
  final Color border;
  final Color muted;
  final Color liked;

  const AppPalette({
    required this.border,
    required this.muted,
    required this.liked,
  });

  @override
  AppPalette copyWith({Color? border, Color? muted, Color? liked}) {
    return AppPalette(
      border: border ?? this.border,
      muted: muted ?? this.muted,
      liked: liked ?? this.liked,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      border: Color.lerp(border, other.border, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      liked: Color.lerp(liked, other.liked, t)!,
    );
  }
}

extension AppPaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

/// Ilova uchun umumiy theme: minimal, "qog'oz" uslubi.
class AppTheme {
  AppTheme._();

  static const Color _lightBg = Color(0xFFF7F6F3);
  static const Color _lightSurface = Color(0xFFFFFFFF);
  static const Color _lightText = Color(0xFF1C1B19);
  static const Color _lightMuted = Color(0xFF6F6C65);
  static const Color _lightBorder = Color(0xFFE7E4DE);

  static const Color _darkBg = Color(0xFF111110);
  static const Color _darkSurface = Color(0xFF1A1A18);
  static const Color _darkText = Color(0xFFF2F0EB);
  static const Color _darkMuted = Color(0xFF9C988F);
  static const Color _darkBorder = Color(0xFF2B2A27);

  static const Color _liked = Color(0xFFB0563C);

  static ThemeData light() => _build(
    brightness: Brightness.light,
    background: _lightBg,
    surface: _lightSurface,
    text: _lightText,
    muted: _lightMuted,
    border: _lightBorder,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    background: _darkBg,
    surface: _darkSurface,
    text: _darkText,
    muted: _darkMuted,
    border: _darkBorder,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color text,
    required Color muted,
    required Color border,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: text,
      onPrimary: background,
      secondary: _liked,
      onSecondary: Colors.white,
      error: const Color(0xFFB3261E),
      onError: Colors.white,
      surface: surface,
      onSurface: text,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
    );

    return base.copyWith(
      extensions: [AppPalette(border: border, muted: muted, liked: _liked)],
      textTheme: GoogleFonts.interTextTheme(
        base.textTheme,
      ).apply(bodyColor: text, displayColor: text),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 24,
        iconTheme: IconThemeData(color: text),
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
    );
  }

  /// Iqtibos matni uchun "editorial" serif shrift.
  static TextStyle quote({
    double size = 20,
    double height = 1.5,
    FontWeight weight = FontWeight.w500,
    Color? color,
  }) {
    return GoogleFonts.lora(
      fontSize: size,
      height: height,
      fontWeight: weight,
      color: color,
    );
  }

  /// Ekran sarlavhalari uchun serif shrift.
  static TextStyle display({
    double size = 28,
    FontWeight weight = FontWeight.w600,
    Color? color,
  }) {
    return GoogleFonts.lora(
      fontSize: size,
      fontWeight: weight,
      letterSpacing: -0.3,
      color: color,
    );
  }

  /// Kichik yorliqlar uchun (katta harfli).
  static TextStyle label({Color? color, double size = 11}) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.8,
      color: color,
    );
  }
}
