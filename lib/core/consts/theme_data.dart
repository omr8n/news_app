import 'package:flutter/material.dart';
import 'package:news_app_rest_api/core/consts/global_colors.dart';
// import 'package:news_app_rest_api/core/consts/global_colors.dart' as AppColors;
// import 'global_colors.dart';

// class Styles {
//   static ThemeData themeData(bool isDarkTheme, BuildContext context) {
//     return ThemeData(
//       scaffoldBackgroundColor: isDarkTheme
//           ? darkScaffoldColor
//           : lightScaffoldColor,
//       primaryColor: isDarkTheme ? darkCardColor : lightCardColor,
//       //  backgroundColor: isDarkTheme ? darkBackgroundColor : lightBackgroundColor,
//       hintColor: isDarkTheme ? Colors.grey.shade400 : Colors.grey.shade700,
//       textSelectionTheme: TextSelectionThemeData(
//         cursorColor: isDarkTheme ? Colors.white : Colors.black,
//         selectionColor: Colors.blue,

//         // selectionHandleColor: Colors.blue,
//       ),
//       textTheme: Theme.of(context).textTheme.apply(
//         bodyColor: isDarkTheme ? Colors.white : Colors.black,
//         displayColor: isDarkTheme ? Colors.white : Colors.black,
//       ),
//       cardColor: isDarkTheme ? darkCardColor : lightCardColor,
//       brightness: isDarkTheme ? Brightness.dark : Brightness.light,
//       colorScheme: ThemeData().colorScheme.copyWith(
//         secondary: isDarkTheme ? darkIconsColor : lightIconsColor,
//         brightness: isDarkTheme ? Brightness.dark : Brightness.light,
//       ),
//     );
//   }
// }

class MyThemeData {
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    hintColor: Colors.grey.shade700,
    scaffoldBackgroundColor: AppColors.lightScaffoldColor,
    cardColor: AppColors.lightCardColor,
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      iconTheme: const IconThemeData(color: Colors.black),
      backgroundColor: AppColors.lightBackgroundColor,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: const TextStyle(color: Colors.black),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      contentPadding: const EdgeInsets.all(10),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(width: 1, color: Colors.transparent),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: Colors.red),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 1,
          color: Colors.red,
          //   color: Theme.of(context).colorScheme.error,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      //backgroundColor: const Color.fromARGB(255, 184, 101, 101),
      // selectedItemColor: Color(value)
      //  unselectedItemColor:
    ),
  );

  static final ThemeData darkTheme = ThemeData.dark().copyWith(
    hintColor: Colors.grey.shade400,
    scaffoldBackgroundColor: AppColors.darkScaffoldColor,
    cardColor: AppColors.darkCardColor,
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(
      iconTheme: const IconThemeData(color: Colors.white),
      backgroundColor: AppColors.darkScaffoldColor,

      elevation: 0,
      centerTitle: false,
      titleTextStyle: const TextStyle(color: Colors.white),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      contentPadding: const EdgeInsets.all(10),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(width: 1, color: Colors.transparent),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: Colors.white),
        borderRadius: BorderRadius.circular(8),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: Colors.red),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 1,
          color: Colors.red,
          // color:
          //   color: Theme.of(context).colorScheme.error,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    // bottomNavigationBarTheme: BottomNavigationBarThemeData(
    //   backgroundColor: const Color.fromARGB(255, 184, 101, 101),
    // ),
  );
}
