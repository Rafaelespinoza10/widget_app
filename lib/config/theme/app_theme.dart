import 'package:flutter/material.dart';

const colorList = <Color>[
    Colors.blue, 
    Colors.green,
    Colors.red,
    Colors.purple,
    Colors.pink,
    Colors.deepPurple,
    Colors.orange,
    Colors.pinkAccent,
    Colors.yellow,
    Colors.teal,
    Colors.blueGrey,
    Colors.brown,
    Colors.grey,
    Colors.black,
    Colors.white,
    Colors.redAccent,
    Colors.greenAccent,
    Colors.purpleAccent,
    Colors.orangeAccent,
    Colors.pinkAccent,
    Colors.yellowAccent,
];

class AppTheme {

    final int selectedColor;
    final bool isDarkmode;
    AppTheme({
        this.selectedColor = 0,
        this.isDarkmode = false
    }): 
    assert ( selectedColor >= 0, 'Selected color must be greater than 0' ),
    assert ( selectedColor < colorList.length, 'Selected color must be less than ${colorList.length - 1}' );

    ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        brightness: isDarkmode ? Brightness.dark : Brightness.light,
        colorSchemeSeed: colorList[selectedColor],
        appBarTheme: AppBarTheme(
            centerTitle: false,
        ),
        
    );

    AppTheme copyWith({
        bool? isDarkmode,
        int? selectedColor,
    }) => AppTheme(
        isDarkmode: isDarkmode ?? this.isDarkmode,
        selectedColor: selectedColor ?? this.selectedColor
    );
}

