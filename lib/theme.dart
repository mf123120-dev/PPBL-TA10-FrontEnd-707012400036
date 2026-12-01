import 'package:flutter/material.dart';

const kUngu = Color(0xFF6D28D9);
const kUnguTombol = Color(0xFF7C3AED);
const kLatar = Color(0xFFF5F3FF);

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: kUnguTombol),
  scaffoldBackgroundColor: kLatar,
  appBarTheme: const AppBarTheme(
    backgroundColor: kUngu,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kUnguTombol,
      foregroundColor: Colors.white,
      minimumSize: const Size.fromHeight(46),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: kUnguTombol,
    foregroundColor: Colors.white,
    shape: CircleBorder(),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFFEDE9FE),
    selectedItemColor: kUngu,
    unselectedItemColor: Colors.black54,
  ),
);
