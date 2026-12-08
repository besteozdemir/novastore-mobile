// The course uses SDK-only dependencies, so keep the SDK Material API.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

const catalogGreen = Color(0xFF234C3C);
const catalogBackground = Color(0xFFF7F8F5);

ThemeData buildCatalogTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: catalogGreen,
      primary: catalogGreen,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: catalogBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: catalogBackground,
      foregroundColor: catalogGreen,
      surfaceTintColor: Colors.transparent,
    ),
  );
}
