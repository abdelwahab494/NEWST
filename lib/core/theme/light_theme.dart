import 'package:newst/imports.dart';

ThemeData lightTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.bg1,
  appBarTheme: AppBarTheme(backgroundColor: AppColors.bg2),
  primaryColor: AppColors.primary,
  textTheme: TextTheme(
    displayMedium: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.bold,
      fontSize: 20,
      color: AppColors.text1,
      letterSpacing: 0,
    ),
    displaySmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w700,
      fontSize: 16,
      color: AppColors.text,
    ),
    titleMedium: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: 16,
      color: AppColors.text,
    ),
    titleSmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w700,
      fontSize: 14,
      color: AppColors.text4,
    ),
    bodySmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: 12,
      color: AppColors.text4,
    ),
    labelSmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: AppColors.text,
    ),
    labelMedium: GoogleFonts.schibstedGrotesk(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: AppColors.text,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.text,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      textStyle: GoogleFonts.libreBaskerville(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.text4,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      fixedSize: Size.fromWidth(double.infinity),
      textStyle: GoogleFonts.libreBaskerville(
        fontWeight: FontWeight.w400,
        fontSize: 16,
        color: AppColors.text4,
      ),
    ),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.bg2,
    elevation: 10,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primary,
    unselectedItemColor: AppColors.text2,
    selectedLabelStyle: GoogleFonts.roboto(
      fontWeight: FontWeight.w500,
      fontSize: 12,
    ),
    unselectedLabelStyle: GoogleFonts.roboto(
      fontWeight: FontWeight.w500,
      fontSize: 12,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.bg2,
    hintStyle: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: AppColors.text3,
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(3),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(3),
    ),
    errorStyle: TextStyle(fontWeight: FontWeight.w700),
  ),
);
