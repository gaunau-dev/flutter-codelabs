import 'package:flt_codelab/app/config/theme_mode_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app/pages/home_page.dart';
import 'app/config/theme.dart';
import 'package:flt_codelab/app/presentation/core/constants.dart';
import 'app/pages/login_page.dart'; // 1. Import trang Login
import 'app/pages/sign_up_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeModeNotifier(),
      child: const Apps(),
    ),
  );
}

class Apps extends StatefulWidget {
  const Apps({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AppsState();
  }
}

class _AppsState extends State<Apps> {
  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeModeNotifier>().mode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: AppConstants.appTitle,

      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,

      // 2. Thêm các routes
      initialRoute: '/home', // Route bắt đầu
      routes: {
        '/login': (context) => LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/home': (context) => HomePage(
          onThemeChanged: (newMode) {
            context.read<ThemeModeNotifier>().setThemeMode(newMode);
          },
        ),
      },
    );
  }
}

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }
}
