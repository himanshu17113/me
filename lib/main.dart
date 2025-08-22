import 'package:flutter/material.dart';

import 'const.dart';
import 'constants.dart'; // Assuming ColorSeed is defined here
import 'presentaton/home/pages/home.dart';
import 'util/animate_theme.dart';

// The 'Them' class was unused and has been removed.

void main() {
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  // State is now properly contained within the State class.
  ThemeMode _themeMode = ThemeMode.dark;
  ColorSeed _colorSelected = ColorSeed.white;

  // Determines if the light theme should be used based on the current ThemeMode.
  bool get useLightMode {
    switch (_themeMode) {
      case ThemeMode.system:
        // Accessing platformBrightness via a context-aware method.
        return View.of(context).platformDispatcher.platformBrightness == Brightness.light;
      case ThemeMode.light:
        return true;
      case ThemeMode.dark:
        return false;
    }
  }

  // Callback to handle theme brightness changes.
  void handleBrightnessChange(bool useLightMode) {
    setState(() {
      _themeMode = useLightMode ? ThemeMode.light : ThemeMode.dark;
    });
  }

  // Callback to handle color seed changes.
  void handleColorSelect(int value) {
    setState(() {
      _colorSelected = ColorSeed.values[value];
    });
  }

  @override
  Widget build(BuildContext context) {
       theme = Theme.of(context);
    colorScheme = theme.colorScheme;
    mediaQueryData = MediaQuery.of(context);
    screenHeight = mediaQueryData.size.height;
    screenWidth = mediaQueryData.size.width;
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Portfolio',
        themeMode: _themeMode,
        // Using a consistent scroll behavior across the app.
        scrollBehavior: const ScrollBehavior().copyWith(scrollbars: false),
        // Light theme definition.
        theme: ThemeData(
          colorSchemeSeed: _colorSelected.color,
          useMaterial3: true,
          brightness: Brightness.light,
        ),
        // Dark theme definition.
        darkTheme: ThemeData(
          colorSchemeSeed: _colorSelected.color,
          useMaterial3: true,
          brightness: Brightness.dark,
        ),
        // Setting themeAnimationDuration to zero prevents the default MaterialApp
        // animation from conflicting with our custom AnimateTheme transition.
        themeAnimationDuration: Duration.zero,
        // High contrast themes for accessibility.
        highContrastDarkTheme: ThemeData.from(
          colorScheme: const ColorScheme.highContrastDark(),
          useMaterial3: true,
        ),
        highContrastTheme: ThemeData.from(
          colorScheme: const ColorScheme.highContrastLight(),
          useMaterial3: true,
        ),
        home: AnimateTheme(
      light: useLightMode,
      child:  Home(
          useLightMode: useLightMode,
          colorSelected: _colorSelected,
          handleBrightnessChange: handleBrightnessChange,
          handleColorSelect: handleColorSelect,
        ),
      ),
    );
  }
}
