import 'package:flutter/material.dart';

import '../../../product/utils/padding/page_padding.dart';
import '../../../product/utils/radius/general_radius.dart';

class ThemeManager {
  static ThemeData craeteTheme() => ThemeData(
        fontFamily: 'Roboto',
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
          headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          titleMedium: TextStyle(fontSize: 16.0),
          titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400),
          bodyLarge: TextStyle(fontSize: 12.0),
          bodyMedium: TextStyle(fontSize: 10.0),
        ),
        buttonTheme: const ButtonThemeData(
            colorScheme: ColorScheme.light(
                onTertiaryContainer: Colors.red, onPrimaryContainer: Colors.orange, onErrorContainer: Colors.blue)),
        bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.white),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff3abcbc),
            foregroundColor: Colors.white,
            alignment: Alignment.centerLeft,
            shape: const RoundedRectangleBorder(borderRadius: GeneralRadius.allLow()),
          ),
        ),

        inputDecorationTheme: _inputDecoration(),
        bottomAppBarTheme: const BottomAppBarThemeData(
          //color: theme.colors.colorScheme?.onSecondary,
          elevation: 10,
          shape: CircularNotchedRectangle(),
        ),
        // textSelectionTheme: TextSelectionThemeData(
        //   cursorColor: theme.colors.cursorColor,
        //   selectionColor: theme.colors.switchBackgroundColor?.withValues(alpha:0.1),
        // ),
        appBarTheme: _appBarTheme(),
        scaffoldBackgroundColor: const Color(0xffffffff),
        colorScheme: const ColorScheme(
          primary: Colors.white,
          onSurfaceVariant: Color(0xffffffff),
          onSecondary: Color(0xff3abcbc),
          error: Color(0xff900000), //x
          onPrimary: Colors.white,
          onSurface: Color(0xff6B6B69),
          surface: Color(0xffffffff),
          secondary: Colors.deepPurpleAccent,
          onError: Colors.red,
          brightness: Brightness.light,
        ),
        cardTheme: const CardThemeData(elevation: 10, shadowColor: Color(0xfffafafa)),
      );

  static InputDecorationTheme _inputDecoration() {
    return InputDecorationTheme(
      prefixIconColor: Colors.grey.shade300,
      focusedBorder: const OutlineInputBorder(borderRadius: GeneralRadius.allLow()),
      enabledBorder: const OutlineInputBorder(
        borderRadius: GeneralRadius.allLow(),
        borderSide: BorderSide(color: Colors.white),
      ),
      hintStyle: TextStyle(color: Colors.grey.shade400),
      fillColor: const Color(0xff3abcbc),
      contentPadding: const PagePadding.horizontalLowSymmetric(),
      disabledBorder: const OutlineInputBorder(borderRadius: GeneralRadius.allLow()),
    );
  }

  static AppBarTheme _appBarTheme() {
    return const AppBarTheme(
      color: Colors.white,
      // backgroundColor: theme.colors.colorScheme?.onSecondary,
      elevation: 5,
      iconTheme: IconThemeData(color: Color(0xff292f3b)),
      titleTextStyle: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold, color: Color(0xff292f3b)),
    );
  }
}
