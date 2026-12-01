import 'package:flutter/material.dart';
import 'home.dart';

const brown = Color(0xFF4B2818);
const offWhite = Color(0xFFFFF9E7);

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CoffeeLab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: brown,

        appBarTheme: const AppBarTheme(
          backgroundColor: brown,
          foregroundColor: offWhite,
          centerTitle: true,
        ),

        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: offWhite),
          bodyLarge: TextStyle(color: offWhite),
        ),

        radioTheme: const RadioThemeData(
          fillColor: WidgetStatePropertyAll(offWhite),
        ),

        checkboxTheme: const CheckboxThemeData(
          fillColor: WidgetStatePropertyAll(offWhite),
          checkColor: WidgetStatePropertyAll(brown),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: offWhite,
            foregroundColor: brown,
          ),
        ),

        dividerTheme: const DividerThemeData(
          color: offWhite,
          thickness: 1,
        ),
      ),
      home: const Home(),
    );
  }
}