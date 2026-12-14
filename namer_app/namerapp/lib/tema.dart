import 'package:flutter/material.dart';

class Tema {
  late ColorScheme esquema;
  Color semilla;

  Tema(this.semilla) {
      esquema = ColorScheme.fromSeed(seedColor: semilla);
      }

  ThemeData getTema(){
      return ThemeData(colorScheme: esquema);
  }
}