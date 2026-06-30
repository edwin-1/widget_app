import 'package:flutter/material.dart';

const colorList = <Color> [
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
  Colors.indigoAccent,
  Colors.deepPurple,
  Colors.deepOrange,
  Colors.amber
];

class AppTheme {

  final int selectedColor;
  final bool iconCounter;

  AppTheme({
    this.selectedColor = 0,
    this.iconCounter = false
  }):assert(selectedColor >= 0, 'Selected color must be greater than 0'),
    assert(selectedColor < colorList.length, 
    'Selected color must be less or equals than ${colorList.length - 1}');

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    brightness:  iconCounter ? Brightness.dark : Brightness.light,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: const AppBarTheme(
      centerTitle: false,
    )
  );

  AppTheme copyWith({
    int? selectedColor,
    bool? iconCounter
  }) => AppTheme(
    selectedColor: selectedColor ?? this.selectedColor,
    iconCounter: iconCounter ?? this.iconCounter
  );
}