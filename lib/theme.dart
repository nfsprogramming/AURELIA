import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AureliaThemeId { cream, espresso, amber }

class AureliaColors {
  const AureliaColors({
    required this.id,
    required this.name,
    required this.tagline,
    required this.bgTop,
    required this.bgMid,
    required this.bgBottom,
    required this.glow,
    required this.text,
    required this.muted,
    required this.accent,
    required this.onAccent,
    required this.surface,
    required this.line,
    required this.nav,
    required this.shadow,
    required this.dark,
    required this.sheet,
    required this.field,
  });

  final AureliaThemeId id;
  final String name;
  final String tagline;
  final Color bgTop;
  final Color bgMid;
  final Color bgBottom;
  final Color glow;
  final Color text;
  final Color muted;
  final Color accent;
  final Color onAccent;
  final Color surface;
  final Color line;
  final Color nav;
  final Color shadow;
  final bool dark;
  final Color sheet;
  final Color field;

  static const cream = AureliaColors(
    id: AureliaThemeId.cream,
    name: 'Cream',
    tagline: 'Ivory paper, roasted ink',
    bgTop: Color(0xFFFFF8F1),
    bgMid: Color(0xFFF6EFE4),
    bgBottom: Color(0xFFEFE3D2),
    glow: Color(0x55FFC48A),
    text: Color(0xFF2B1408),
    muted: Color(0xFF8A6552),
    accent: Color(0xFFE36A1C),
    onAccent: Color(0xFF2B0F04),
    surface: Color(0xFFFFFFFF),
    line: Color(0x1F2B1408),
    nav: Color(0xFFFBF7F1),
    shadow: Color(0x1A2B1408),
    dark: false,
    sheet: Color(0xFFFFF8F1),
    field: Color(0xFFF3E8DA),
  );

  static const espresso = AureliaColors(
    id: AureliaThemeId.espresso,
    name: 'Espresso',
    tagline: 'The house roast',
    bgTop: Color(0xFF9A3608),
    bgMid: Color(0xFF6E2406),
    bgBottom: Color(0xFF2E0F04),
    glow: Color(0x73FF9A4D),
    text: Color(0xFFF4EBDD),
    muted: Color(0xFFF0D2BC),
    accent: Color(0xFFFF9A4D),
    onAccent: Color(0xFF2B0F04),
    surface: Color(0x12FFFFFF),
    line: Color(0x24F4EBDD),
    nav: Color(0xEB281004),
    shadow: Color(0x00000000),
    dark: true,
    sheet: Color(0xFF4A1A07),
    field: Color(0x14FFFFFF),
  );

  static const amber = AureliaColors(
    id: AureliaThemeId.amber,
    name: 'Amber',
    tagline: 'Sunlit orange',
    bgTop: Color(0xFFFFB067),
    bgMid: Color(0xFFF07820),
    bgBottom: Color(0xFFC2410C),
    glow: Color(0x66FFFFFF),
    text: Color(0xFFFFF8F2),
    muted: Color(0xFFFFE4C8),
    accent: Color(0xFFFFF4E6),
    onAccent: Color(0xFF5A1400),
    surface: Color(0x24FFFFFF),
    line: Color(0x38FFF4E6),
    nav: Color(0xE8A33A0C),
    shadow: Color(0x22000000),
    dark: true,
    sheet: Color(0xFFB8430E),
    field: Color(0x24FFFFFF),
  );

  static const all = [cream, espresso, amber];

  static AureliaColors byId(AureliaThemeId id) {
    return all.firstWhere((c) => c.id == id);
  }
}

class AureliaType {
  static TextStyle display(
    Color color,
    double size, {
    FontWeight weight = FontWeight.w600,
    FontStyle style = FontStyle.normal,
    double height = 1.08,
  }) {
    return GoogleFonts.fraunces(
      color: color,
      fontSize: size,
      fontWeight: weight,
      fontStyle: style,
      height: height,
      letterSpacing: -0.3,
    );
  }

  static TextStyle sans(
    Color color,
    double size, {
    FontWeight weight = FontWeight.w500,
    double height = 1.35,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.figtree(
      color: color,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle eyebrow(Color color) {
    return GoogleFonts.figtree(
      color: color,
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.7,
      height: 1.2,
    );
  }
}

ThemeData aureliaTheme(AureliaColors c) {
  final base = c.dark ? ThemeData.dark() : ThemeData.light();
  return base.copyWith(
    scaffoldBackgroundColor: Colors.transparent,
    splashFactory: InkRipple.splashFactory,
    colorScheme: ColorScheme(
      brightness: c.dark ? Brightness.dark : Brightness.light,
      primary: c.accent,
      onPrimary: c.onAccent,
      secondary: c.accent,
      onSecondary: c.onAccent,
      surface: c.surface,
      onSurface: c.text,
      error: const Color(0xFFB42318),
      onError: Colors.white,
    ),
    textTheme: GoogleFonts.figtreeTextTheme(base.textTheme).apply(
      bodyColor: c.text,
      displayColor: c.text,
    ),
  );
}

String inr(int n) {
  final sign = n < 0 ? '−' : '';
  return '$sign₹${n.abs()}';
}
