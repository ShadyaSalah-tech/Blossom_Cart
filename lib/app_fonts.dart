import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class Appfonts {
  // Using GoogleFonts.poppins to ensure font availability without local assets
  // while maintaining the requested properties.
  
  static TextStyle textStyle = GoogleFonts.poppins(
    color: Colors.grey,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle textStyle2 = GoogleFonts.poppins(
    color: AppColor.white,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle textStyle4 = GoogleFonts.poppins(
    color: AppColor.black,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
  
  static TextStyle textStyle3 = GoogleFonts.poppins(
    color: AppColor.primaryColor,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}
