import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'core/localization.dart';
import 'features/onboarding/welcome_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/projects/new_project_screen.dart';
import 'features/profile/profile_screen.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.system;
  Locale _locale = const Locale('fa');

  void setTheme(ThemeMode mode) => setState(() => _mode = mode);
  void setLocale(Locale locale) => setState(() => _locale = locale);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ClipCraft',
      theme: lightTheme(),
      darkTheme: darkTheme(),
      themeMode: _mode,
      locale: _locale,
      supportedLocales: const [Locale('fa'), Locale('en')],
      localizationsDelegates: const [AppLocalizations.delegate],
      routes: {
        '/': (_) => WelcomeScreen(onGetStarted: () => Navigator.pushNamed(context, '/login')),
        '/login': (_) => const LoginScreen(),
        '/new': (_) => const NewProjectScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}
