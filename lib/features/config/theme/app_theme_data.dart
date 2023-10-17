import 'package:flutter/material.dart';

final appThemeData = ThemeData(
  colorScheme: const ColorScheme.light(
    primary: Color(0xffD43030),
    background: Color(0xfffdfdfd),
  ),
  primarySwatch: Colors.red,
  bottomAppBarTheme: const BottomAppBarTheme(
    height: 64,
    elevation: 1,
    padding: EdgeInsets.symmetric(horizontal: 4),
  ),
);
