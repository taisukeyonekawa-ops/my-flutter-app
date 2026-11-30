import 'package:material_ui/material_ui.dart';

/// 赤ちょうちんの居酒屋をイメージした配色。
class AppColors {
  static const background = Color(0xFF1B100C); // 煤けた木の黒茶
  static const surface = Color(0xFF2A1A14); // カウンターの木目
  static const lantern = Color(0xFFC62828); // 赤ちょうちん
  static const lanternDark = Color(0xFF8E1B1B);
  static const gold = Color(0xFFE8B04B); // 灯りの金
  static const cream = Color(0xFFF6EBD9); // のれん・紙の白
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.lantern,
    brightness: Brightness.dark,
  ).copyWith(
    primary: AppColors.lantern,
    onPrimary: AppColors.cream,
    secondary: AppColors.gold,
    onSecondary: AppColors.background,
    surface: AppColors.surface,
    onSurface: AppColors.cream,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.cream,
      centerTitle: true,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.lantern,
        foregroundColor: AppColors.cream,
        minimumSize: const Size(double.infinity, 60),
        textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.gold,
        side: const BorderSide(color: AppColors.gold, width: 1.5),
        minimumSize: const Size(double.infinity, 56),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      labelStyle: const TextStyle(color: AppColors.gold),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.gold),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
      ),
    ),
  );
}
