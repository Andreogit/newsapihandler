import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppFonts {
  static TextStyle text = GoogleFonts.montserrat(
    fontSize: 16,
    color: Colors.black,
    fontWeight: FontWeight.w500,
  );

  static TextStyle textMedium = text.copyWith(fontSize: 18);

  static TextStyle appbar = GoogleFonts.montserrat(
    fontSize: 24,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  static TextStyle header = GoogleFonts.montserrat(
    fontSize: 28,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
}
