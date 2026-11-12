import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import 'light_color.dart';

ThemeData lightTheme = ThemeData(
  scaffoldBackgroundColor: const Color(0xFFF5F5F5),
  useMaterial3: true,
  colorScheme: ColorScheme.light(),
  brightness: Brightness.light,
  primaryColor: LightColor.primaryColor,

  appBarTheme: AppBarTheme(
    backgroundColor: const Color(0xFFFFFFFF),
    titleTextStyle: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: AppSizes.sp16,
      color: Color(0xFF141414),
    ),
  ),
  // switchTheme: SwitchThemeData(
  //   trackColor: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return Color(0xFF15B86C);
  //     }
  //     return Color(0xFFFFFFFF);
  //   }),
  //   thumbColor: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return Color(0xFFFFFCFC);
  //     }
  //     return Color(0xFF9E9E9E);
  //   }),
  //   trackOutlineColor: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return Colors.transparent;
  //     }
  //     return Color(0xFF9E9E9E);
  //   }),
  //   trackOutlineWidth: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return 0;
  //     }
  //     return 2;
  //   }),
  // ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: LightColor.primaryColor,
      foregroundColor: Color(0xFFFFFCFC),
      minimumSize: Size.fromHeight(AppSizes.h52),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      textStyle: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: AppSizes.sp16,
      ),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: LightColor.primaryColor),
  ),

  // floatingActionButtonTheme: FloatingActionButtonThemeData(
  //   backgroundColor: Color(0xFF15B86C),
  //   foregroundColor: Color(0xFFFFFCFC),
  //   extendedTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
  // ),
  //
  textTheme: TextTheme(
    displaySmall: TextStyle(
      color: Color(0xFF363636),
      fontWeight: FontWeight.w700,
      fontSize: AppSizes.sp20,
    ),
    //   displayLarge: TextStyle(
    //     color: Color(0xFF161F1B),
    //     fontSize: 32,
    //     fontWeight: FontWeight.w400,
    //   ),
    bodyLarge: TextStyle(),
    bodyMedium: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp16,
      fontWeight: FontWeight.w400,
    ),

    bodySmall: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp14,
      fontWeight: FontWeight.w400,
    ),

    labelMedium: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp14,
      fontWeight: FontWeight.w700,
    ),

    titleSmall: TextStyle(
      color: Color(0xFF141414),
      fontSize: AppSizes.sp12,
      fontWeight: FontWeight.w400,
    ),
    //   // for done task
    titleMedium: TextStyle(
      color: Color(0xFF141414),
      fontSize: AppSizes.sp16,
      fontWeight: FontWeight.w400,
    ),
    labelSmall: TextStyle(
      color: Color(0xFF161F1B),
      fontSize: AppSizes.sp14,
      fontWeight: FontWeight.w400,
    ),

    labelLarge: TextStyle(
      color: Color(0xFF161F1B),
      fontSize: AppSizes.sp16,
      fontWeight: FontWeight.w400,
    ),
    titleLarge: TextStyle(
      color: Color(0xFF141414),
      fontSize: AppSizes.sp14,
      fontWeight: FontWeight.w400,
    ),
  ),
  inputDecorationTheme: InputDecorationThemeData(
    filled: true,
    fillColor: Color(0xFFFFFFFF),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: Color(0xFFD1DAD6), width: 0.5),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: Color(0xFFD1DAD6), width: 0.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: Colors.red, width: 0.5),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: Color(0xFFD1DAD6), width: 0.5),
    ),
    hintStyle: TextStyle(
      color: Color(0xFF9E9E9E),
      fontSize: AppSizes.sp16,
      fontWeight: FontWeight.w400,
    ),
  ),
  // checkboxTheme: CheckboxThemeData(
  //   shape: RoundedRectangleBorder(
  //     borderRadius: BorderRadiusGeometry.circular(4),
  //   ),
  //   side: BorderSide(width: 2, color: Color(0xFFD1DAD6)),
  // ),
  //
  // iconTheme: IconThemeData(color: Color(0xFF161F1B)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      color: Color(0xFF161F1B),
      fontWeight: FontWeight.w400,
      fontSize: 16,
    ),
  ),
  // ),
  // textSelectionTheme: TextSelectionThemeData(
  //   cursorColor: Colors.black,
  //   selectionColor: Colors.lightBlueAccent,
  //   selectionHandleColor: Colors.lightBlueAccent,
  // ),
  // dividerTheme: DividerThemeData(color: Color(0xFFD1DAD6)),

  // popupMenuTheme: PopupMenuThemeData(
  //   color: Color(0xFFF6F7F9),
  //   elevation: 2,
  //   labelTextStyle: WidgetStateProperty.all(
  //     TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: Colors.black),
  //   ),
  //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  // ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: const Color(0xFFF6F7F9),
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: Color(0xFF363636),
    selectedItemColor: LightColor.primaryColor,
  ),
);
