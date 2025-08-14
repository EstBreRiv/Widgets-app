import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.blue,
  Colors.green,
  Colors.red,
  Colors.teal,
  Colors.yellow,
];

class AppTheme {
  final int selectedColor;
  final bool isDarkMode;
  AppTheme({this.isDarkMode = false,this.selectedColor = 0}):assert(selectedColor >= 0, 'selected color must be greater than 0'), 
  assert(selectedColor < colorList.length, 'selected color must be lower than colorList');

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    brightness: isDarkMode ? Brightness.dark : Brightness.light,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: const AppBarTheme(
      centerTitle: false
    )
  );

  //Copy with me permite copiar la instancia de la clase y poder alterarla sin modificar los finals
  AppTheme copyWith({
    int? selectedColor,
    bool? isDarkMode
}) => AppTheme(
    selectedColor: selectedColor ?? this.selectedColor,
    isDarkMode: isDarkMode ?? this.isDarkMode
  );

}