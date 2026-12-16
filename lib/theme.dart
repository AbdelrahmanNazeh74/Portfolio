import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const cobalt = Color(0xFF1B3FD6);
const ink = Color(0xFF0E1430);
const paper = Color(0xFFF4F6FC);
const muted = Color(0xFF55607A);
const line = Color(0xFFDDE2F0);
const live = Color(0xFF2EE6A8);

const phoneBreak = 600.0;
const desktopBreak = 1024.0;

TextStyle display(double size, {Color color = ink}) => GoogleFonts.bricolageGrotesque(
    fontSize: size, fontWeight: FontWeight.w700, height: 1.05, letterSpacing: -0.5, color: color);

TextStyle body(double size, {Color color = ink, FontWeight weight = FontWeight.w400}) =>
    GoogleFonts.manrope(fontSize: size, color: color, fontWeight: weight, height: 1.55);

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: cobalt).copyWith(primary: cobalt, surface: paper),
    scaffoldBackgroundColor: paper,
  );
  return base.copyWith(textTheme: GoogleFonts.manropeTextTheme(base.textTheme));
}
