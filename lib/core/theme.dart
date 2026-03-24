import 'package:flutter/material.dart';

class AutoFixTheme {
  // --- الألوان الأساسية ---
  static const _brandBlue = Color(0xFF246BFD);
  static const _bgLight = Color(0xFFF8FAFF);
  static const _bgDark = Color(0xFF0F172A); // خلفية الوضع الداكن
  static const _textPrimaryLight = Color(0xFF0F172A);
  static const _textPrimaryDark = Color(0xFFF8FAFF);
  static const _textSecondary = Color(0xFF64748B);
  static const _cardWhite = Color(0xFFFFFFFF);
  static const _cardDark = Color(0xFF1E293B);

  static ThemeData getTheme(Locale locale, Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final bool isArabic = locale.languageCode == 'ar';

    // --- اختيار الخط بناءً على اللغة ---
    // تم اختيار خط Cairo للعربية لضمان عدم تقطع الحروف
    final String fontFamily = isArabic ? 'Cairo' : 'Roboto';

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      primaryColor: _brandBlue,
      scaffoldBackgroundColor: isDark ? _bgDark : _bgLight,
      fontFamily: fontFamily,

      colorScheme: ColorScheme.fromSeed(
        seedColor: _brandBlue,
        brightness: brightness,
        primary: _brandBlue,
        onPrimary: Colors.white,
        secondary: _brandBlue,
        onSecondary: Colors.white,
        surface: isDark ? _cardDark : _cardWhite,
        onSurface: isDark ? _textPrimaryDark : _textPrimaryLight,
        error: Colors.redAccent,
        onError: Colors.white,
      ),

      // --- Text Styles (حل مشكلة ارتفاع السطر وقص الحروف) ---
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          height: isArabic ? 1.4 : 1.2, // زيادة الارتفاع للعربية
          color: isDark ? _textPrimaryDark : _textPrimaryLight,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          height: isArabic ? 1.3 : null,
          color: isDark ? _textPrimaryDark : _textPrimaryLight,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          height: isArabic ? 1.4 : null,
          color: isDark ? _textPrimaryDark : _textPrimaryLight,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: isArabic ? 1.4 : null,
          color: _textSecondary,
        ),
        labelLarge: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: _brandBlue,
        ),
      ),

      // --- AppBar ---
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? _bgDark : _bgLight,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: isDark ? _textPrimaryDark : _textPrimaryLight,
        ),
        titleTextStyle: TextStyle(
          color: isDark ? _textPrimaryDark : _textPrimaryLight,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: fontFamily,
          height: isArabic ? 1.2 : null,
        ),
      ),

      // --- Buttons (حل مشكلة النص داخل الأزرار) ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _brandBlue,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: _brandBlue.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center, // ضمان توسيط النص تماماً
          textStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            fontFamily: fontFamily,
            height: isArabic ? 1.1 : null, // ضبط الارتفاع داخل الزر
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          minimumSize: const Size(double.infinity, 56),
        ),
      ),

      // --- Inputs (Text Fields) ---
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? _cardDark : _cardWhite,
        hintStyle: TextStyle(
          color: _textSecondary,
          height: isArabic ? 1.4 : null,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? Colors.transparent : Colors.grey.shade200,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? Colors.transparent : Colors.grey.shade200,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _brandBlue, width: 2),
        ),
      ),

      // --- Card Theme ---
      cardTheme: CardThemeData(
        color: isDark ? _cardDark : Colors.white,
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          side: BorderSide(
            color: isDark ? Colors.white10 : const Color(0xFFF1F5F9),
            width: 1,
          ),
        ),
      ),

      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: _brandBlue,
        selectionColor: _brandBlue,
        selectionHandleColor: _brandBlue,
      ),
    );
  }
}
