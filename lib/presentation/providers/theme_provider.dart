// Create a state boolean provider to control the theme mode

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

final isDarkmodeProvider = StateProvider<bool>((ref) => false);

// List inmutable of colors
final colorListProvider = Provider<List<Color>>((ref) => colorList);

final selectedColorProvider = StateProvider<int>((ref) => 0);

// Object to control the theme
final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppTheme>(
  (ref) => ThemeNotifier(),
  );


// Controller to control the theme
class ThemeNotifier extends StateNotifier<AppTheme>{
  // state = new AppTheme();
  ThemeNotifier() : super(AppTheme());

  void toggleDarkMode() {
    state = state.copyWith(isDarkmode: !state.isDarkmode );
  }

  void changeColorIndex(int colorIndex) {
    state = state.copyWith(selectedColor: colorIndex);
  }

}