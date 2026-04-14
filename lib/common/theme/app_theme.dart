import 'package:flutter/material.dart';
import 'package:zero_waste/common/utils/app_colors.dart';

class AppTheme {
  static const String fontFamily = "NotoSansArabic";
  static const shadowColor = Color(0x19000000);
  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    tertiary: AppColors.tertiary,
    surface: AppColors.backgroundLight,
    onSurface: AppColors.onSurfaceLight,
    onSurfaceVariant: AppColors.backgroundLight,
    onSecondary: AppColors.onSecondary,
    error: Color(0xFFe73f3f),
  );
  static const ColorScheme _darkColorScheme = ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: AppColors.backgroundDark,
  );

  static ThemeData light = ThemeData(
    fontFamily: fontFamily,
    scaffoldBackgroundColor: const Color(0xffeeeeec),
    colorScheme: _lightColorScheme,
    disabledColor: AppColors.disabled,
    shadowColor: const Color(0xAAC2C2C2),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      iconTheme: const IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        fontSize: 29,
        fontWeight: FontWeight.w600,
        color: _lightColorScheme.onSurface,
        fontFamily: fontFamily,
      ),
      backgroundColor: _lightColorScheme.surface,
      elevation: 0,
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(


        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          color: Colors.black,
          fontSize: 14,
        ),
        iconColor: AppColors.primary,
        suffixStyle: TextStyle(color: _lightColorScheme.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:  BorderSide(color: _lightColorScheme.primary,width: 2
        ),
        ),
      ),
      textStyle: TextStyle(
        color: _lightColorScheme.onSurfaceVariant,
      ),
    ),
    tabBarTheme: TabBarTheme(
      unselectedLabelColor: _lightColorScheme.onSurface,
      labelColor: _lightColorScheme.primary,
      labelStyle: TextStyle(
        color: _lightColorScheme.primary,
        fontWeight: FontWeight.w700,
        fontSize: 14,
      ),
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: shadowColor,
            offset: Offset(0, 2),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
        color: _lightColorScheme.surface,
      ),
    ),
  elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(175, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: _lightColorScheme.primary,
        foregroundColor: _lightColorScheme.onPrimary,
        iconSize: 16,
        minimumSize: const Size(18, 18),
        maximumSize: const Size(26, 26),
        padding: const EdgeInsets.all(4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _lightColorScheme.tertiary,
      hintStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      labelStyle: const TextStyle(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w500,
      ),
      suffixStyle: TextStyle(color: _lightColorScheme.onSurface),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.tertiary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: _lightColorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: _lightColorScheme.error),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: _lightColorScheme.primary),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.tertiary),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.tertiary),
      ),
      contentPadding: const EdgeInsets.all(12),
      alignLabelWithHint: true,
    ),
    iconTheme: IconThemeData(
      color: _lightColorScheme.onSurface,
    ),
    textTheme: TextTheme(
      titleLarge: const TextStyle(
        color: Colors.black,
        fontSize: 29,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: _lightColorScheme.onSurface,
        fontSize: 23,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        color: _lightColorScheme.onSurface,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        color: _lightColorScheme.onPrimary,
        fontSize: 21,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: TextStyle(
        color: _lightColorScheme.onSurface,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        color: _lightColorScheme.onSurface,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodySmall: TextStyle(
        color: _lightColorScheme.onSurface,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      headlineLarge: TextStyle(
        color: _lightColorScheme.onSurface,
        fontSize: 29,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    ),
    expansionTileTheme: ExpansionTileThemeData(
      textColor: _lightColorScheme.onSurface,
    ),
  );

  static ThemeData dark = ThemeData(
    fontFamily: fontFamily,
    colorScheme: _darkColorScheme,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(175, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.fieldDark,
      suffixStyle: TextStyle(color: _darkColorScheme.onSurface),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(15),
        ),
        borderSide: BorderSide(color: Colors.transparent),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(
          Radius.circular(15),
        ),
        borderSide: BorderSide(color: _darkColorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(
          Radius.circular(15),
        ),
        borderSide: BorderSide(color: _darkColorScheme.error),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(
          Radius.circular(15),
        ),
        borderSide: BorderSide(color: _darkColorScheme.primary),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(15),
        ),
        borderSide: BorderSide(color: Colors.transparent),
      ),
      disabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(15),
        ),
        borderSide: BorderSide(color: Colors.transparent),
      ),
      contentPadding: const EdgeInsets.all(10),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF303030),
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: _darkColorScheme.onSurface,
        fontFamily: fontFamily,
      ),
    ),
    textTheme: const TextTheme(
      labelLarge: TextStyle(color: Colors.white),
    ),
    tabBarTheme: TabBarTheme(
      labelStyle: TextStyle(
        fontFamily: fontFamily,
        color: _darkColorScheme.primary,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
      labelColor: _darkColorScheme.primary,
      unselectedLabelStyle: TextStyle(
        fontFamily: fontFamily,
        color: _darkColorScheme.primary,
        fontSize: 16,
      ),
      unselectedLabelColor: _darkColorScheme.onSurface,
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: shadowColor,
            offset: Offset(0, 2),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
        color: _darkColorScheme.surface,
      ),
    ),
  );
}
