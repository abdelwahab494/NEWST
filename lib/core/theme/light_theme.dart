import 'package:newst/imports.dart';
import 'package:skeletonizer/skeletonizer.dart';

ThemeData lightTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.bg1,
  appBarTheme: AppBarTheme(backgroundColor: AppColors.bg2),
  primaryColor: AppColors.primary,
  textTheme: TextTheme(
    displayMedium: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.bold,
      fontSize: AppSizes.sp20,
      color: AppColors.text1,
      letterSpacing: 0,
    ),
    displaySmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w700,
      fontSize: AppSizes.sp16,
      color: AppColors.text,
    ),
    titleMedium: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: AppSizes.sp16,
      color: AppColors.text,
    ),
    titleSmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w700,
      fontSize: AppSizes.sp14,
      color: AppColors.text4,
    ),
    bodySmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: AppSizes.sp12,
      color: AppColors.text4,
    ),
    labelSmall: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: AppSizes.sp14,
      color: AppColors.text,
    ),
    labelMedium: GoogleFonts.schibstedGrotesk(
      fontWeight: FontWeight.w400,
      fontSize: AppSizes.sp14,
      color: AppColors.text,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.text,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      textStyle: GoogleFonts.libreBaskerville(
        fontSize: AppSizes.sp16,
        fontWeight: FontWeight.w400,
      ),
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.text4,
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.w24,
        vertical: AppSizes.h12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.r6),
      ),
      fixedSize: Size.fromWidth(double.infinity),
      textStyle: GoogleFonts.libreBaskerville(
        fontWeight: FontWeight.w400,
        fontSize: AppSizes.sp16,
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
      fontSize: AppSizes.sp12,
    ),
    unselectedLabelStyle: GoogleFonts.roboto(
      fontWeight: FontWeight.w500,
      fontSize: AppSizes.sp12,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.bg2,
    hintStyle: GoogleFonts.libreBaskerville(
      fontWeight: FontWeight.w400,
      fontSize: AppSizes.sp14,
      color: AppColors.text3,
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(AppSizes.r3),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(AppSizes.r3),
    ),
    errorStyle: TextStyle(fontWeight: FontWeight.w700),
  ),
  extensions: [
    SkeletonizerConfigData(
      effect: ShimmerEffect(
        baseColor: Colors.grey.shade400,
        highlightColor: Colors.white,
      ),
    ),
  ],
);
