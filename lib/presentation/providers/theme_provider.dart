import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

//listado de colores inmutables
final colorListProvider = Provider((ref) => colorList);

//un simple boolean
final iconProvider = StateProvider<bool>((ref) => false);

//un simple int
final selectedColorProvider = StateProvider((ref) => 0);

//a object of type apptheme (custom)
final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppTheme>(
  (ref) => ThemeNotifier()
);

//controller or notifier
class ThemeNotifier extends StateNotifier<AppTheme>{
  //state = new AppTheme ()
  ThemeNotifier(): super ( AppTheme() );

  void toggleDarkMode(){
    state = state.copyWith(iconCounter: !state.iconCounter);
  }

  void changeColorIndex(int colorIndex){
    state = state.copyWith(selectedColor: colorIndex);
  }
}