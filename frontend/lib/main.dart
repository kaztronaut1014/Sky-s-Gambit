import 'package:flutter/material.dart';
import 'screens/ui_preview_menu_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(SkysGambitApp());
}

class SkysGambitApp extends StatelessWidget {
  SkysGambitApp({super.key});

  final ValueNotifier<ThemeMode> _themeModeNotifier =
      ValueNotifier<ThemeMode>(ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeModeNotifier,
      builder: (context, currentMode, _) {
        return MaterialApp(
          title: "Sky's Gambit · TP.HCM",
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: currentMode,
          home: UiPreviewMenuScreen(themeNotifier: _themeModeNotifier),
        );
      },
    );
  }
}
