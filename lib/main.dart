import 'package:flutter/material.dart';
import 'widgets/expenses.dart';

var kColorSkcheme = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(0, 154, 160, 166),
);

var kDarkColorSkcheme = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 5, 99, 125),
  brightness: Brightness.dark,
);

void main() {
  runApp(
    MaterialApp(
      darkTheme: ThemeData.dark().copyWith(
        cardTheme: CardThemeData().copyWith(
          color: kDarkColorSkcheme.primaryContainer,
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: kDarkColorSkcheme.primaryContainer,
            foregroundColor: kDarkColorSkcheme.onPrimaryContainer,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: kDarkColorSkcheme.inversePrimary,
            foregroundColor: kDarkColorSkcheme.onPrimaryContainer,
          ),
        ),
      ),
      theme: ThemeData().copyWith(
        colorScheme: kColorSkcheme,
        appBarTheme: AppBarTheme().copyWith(
          backgroundColor: kColorSkcheme.onPrimaryContainer,
          foregroundColor: kColorSkcheme.primaryContainer,
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: kColorSkcheme.primaryContainer,
            foregroundColor: kColorSkcheme.onPrimaryContainer,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: kColorSkcheme.primaryContainer,
            foregroundColor: kColorSkcheme.onPrimaryContainer,
          ),
        ),
        cardTheme: CardThemeData().copyWith(
          color: kColorSkcheme.primaryContainer,
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        ),
        textTheme: ThemeData().textTheme.copyWith(
          titleLarge: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      home: Expenses(),
    ),
  );
}
