import 'package:flutter/material.dart';

abstract class AppColorsTheme {
  Color get transparent;
  Color get mainColor;
  Color get background;
  Color get mainTxt;
  Color get secTxt;
  Color get inputs;
  Color get disable;
  Color get error;
  Color get stroke;
  Color get withe;
  Color get black;
  Brightness get brightness;
}

// --------------------------
// ---------- // Light Theme
// --------------------------
class LightColors extends AppColorsTheme {
  @override
  Brightness get brightness => Brightness.light;

  @override
  Color get mainColor => const Color(0xffFFFFFF); // Main color

  @override
  Color get disable => const Color(0xffA0A0A0); // disable primary

  @override
  Color get mainTxt => const Color(0xff171717); // main text

  @override
  Color get secTxt => const Color(0xffFFFFFF); // Sec text

  @override
  Color get error => const Color(0xffFF3232); // Red

  @override
  Color get stroke => const Color(0xff171717); // borders

  @override
  Color get background => const Color(0xffFFFFFF); // Background

  @override
  Color get inputs => const Color(0xffFFFFFF);

  @override
  Color get black => Colors.black;

  @override
  Color get withe => Colors.white;

  @override
  Color get transparent => Colors.transparent;
}

// --------------------------
// ------------ // Dark Theme
// --------------------------
class DarkColors extends AppColorsTheme {
  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get mainColor => const Color(0xffF6BD00); // Main color

  @override
  Color get background => const Color(0xff121312); // Background

  @override
  Color get stroke => const Color(0xffF6BD00); // borders

  @override
  Color get mainTxt => const Color(0xffFFFFFF); // main text

  @override
  Color get secTxt => const Color(0xff121312); // sec text

  @override
  Color get inputs => const Color(0xff282A28); // textField filled color

  @override
  Color get disable => const Color(0xffFFFFFF).withValues(alpha: 0.60); // disable

  @override
  Color get error => const Color(0xffFF3232); // Red

  @override
  Color get black => Colors.black;

  @override
  Color get withe => Colors.white;

  @override
  Color get transparent => Colors.transparent;
}
