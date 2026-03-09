import 'package:flutter/material.dart';
import 'screen/music_home.dart';

const Color audiSilver = Color(0xFF8A8D8F);
const Color audiRed = Color(0xFFF50538);
const Color audiBlack = Color(0xFF000000);
const Color audiWhite = Color(0xFFFFFFFF);

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: audiBlack,
        colorScheme: const ColorScheme.dark(
          primary: audiRed,
          secondary: audiSilver,
          surface: audiBlack,
          onPrimary: audiWhite,
          onSecondary: audiBlack,
          onSurface: audiWhite,
          outline: audiSilver,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: audiBlack,
          foregroundColor: audiWhite,
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          color: audiBlack,
          surfaceTintColor: Colors.transparent,
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: audiBlack,
          indicatorColor: audiRed,
          labelTextStyle: WidgetStatePropertyAll(TextStyle(color: audiWhite)),
          iconTheme: WidgetStatePropertyAll(IconThemeData(color: audiSilver)),
        ),
        navigationRailTheme: const NavigationRailThemeData(
          backgroundColor: audiBlack,
          indicatorColor: audiRed,
          selectedIconTheme: IconThemeData(color: audiWhite),
          unselectedIconTheme: IconThemeData(color: audiSilver),
          selectedLabelTextStyle: TextStyle(color: audiWhite),
          unselectedLabelTextStyle: TextStyle(color: audiSilver),
        ),
        dividerTheme: const DividerThemeData(color: audiSilver),
      ),

      home: const MusicHomeScreen(),
    );
  }
}
