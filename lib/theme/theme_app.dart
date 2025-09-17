import 'package:flutter/material.dart';

class CustomTheme {
  // Colores primarios
  static const Color primaryColor = Color.fromRGBO(76, 175, 80, 1); // #4CAF50
  static const Color primaryLight = Color.fromRGBO(200, 230, 201, 1); // #C8E6C9
  static const Color primaryDark = Color.fromRGBO(56, 142, 60, 1); // #388E3C

  // Colors secundarios, color acento
  static const Color secondaryColor =
      Color.fromRGBO(76, 175, 80, 1); // #4CAF50 (accent color)
  static const Color secondaryLight =
      Color.fromRGBO(200, 230, 201, 1); // Version clara
  static const Color secondaryDark =
      Color.fromRGBO(56, 142, 60, 1); // Version oscura

  // Colores para advertencias y exitos
  static const Color errorColor = Color.fromRGBO(197, 146, 8, 1); // #C59208
  static const Color successColor = Color.fromRGBO(8, 200, 51, 1); // #08C833

  // Colores de fondo
  static const Color backgroundLight = Colors.white;
  static const Color backgroundDark = Color.fromRGBO(33, 33, 33, 1); // #212121

  // Colores de texto
  static const Color textPrimary = Color.fromRGBO(33, 33, 33, 1); // #212121
  static const Color textSecondary =
      Color.fromRGBO(117, 117, 117, 1); // #757575
  static const Color textIcons = Color.fromRGBO(255, 255, 255, 1); // #FFFFFF

  // Color de divisiones
  static const Color dividerColor = Color.fromRGBO(189, 189, 189, 1); // #BDBDBD

  // Tema claso
  static ThemeData lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      primaryColorLight: primaryLight,
      primaryColorDark: primaryDark,
      colorScheme: const ColorScheme.light().copyWith(
        primary: primaryColor,
        secondary: secondaryColor,
        background: backgroundLight,
        onPrimary: textIcons,
        onSecondary: textIcons,
      ),
      scaffoldBackgroundColor: backgroundLight,
      appBarTheme: const AppBarTheme(
        color: primaryColor,
        iconTheme: IconThemeData(color: textIcons),
        titleTextStyle: TextStyle(
          color: textIcons,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: textSecondary,
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: textIcons,
        ),
      ),
      buttonTheme: const ButtonThemeData(
        buttonColor: primaryColor,
        textTheme: ButtonTextTheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: textIcons,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        labelStyle: TextStyle(color: textSecondary),
        hintStyle: TextStyle(color: textSecondary),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: dividerColor,
        thickness: 1,
        space: 1,
      ),
    );
  }

  // Tema oscuro
  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      primaryColorLight: primaryLight,
      primaryColorDark: primaryDark,
      colorScheme: const ColorScheme.dark().copyWith(
        primary: primaryColor,
        secondary: secondaryColor,
        background: backgroundDark,
        onPrimary: textIcons,
        onSecondary: textIcons,
      ),
      scaffoldBackgroundColor: backgroundDark,
      appBarTheme: const AppBarTheme(
        color: primaryDark,
        iconTheme: IconThemeData(color: textIcons),
        titleTextStyle: TextStyle(
          color: textIcons,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textIcons,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textIcons,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: textIcons,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Color.fromRGBO(255, 255, 255, 0.8),
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: textIcons,
        ),
      ),
      buttonTheme: const ButtonThemeData(
        buttonColor: primaryColor,
        textTheme: ButtonTextTheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: textIcons,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryLight, width: 2),
        ),
        labelStyle: TextStyle(color: Color(0xC7FFFFFF)),
        hintStyle: TextStyle(color: Color(0xC7FFFFFF)),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF424242),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: dividerColor,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
