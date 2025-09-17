import 'package:flutter/material.dart';
import 'package:login_app/theme/theme_app.dart';
import 'package:login_app/theme/theme_provider.dart';
import 'package:login_app/theme/language_provider.dart';
import 'package:provider/provider.dart';
import 'pages/splash/splash_app.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return MaterialApp(
      title: 'Flutter Demo App',
      theme: CustomTheme.lightTheme(),
      darkTheme: CustomTheme.darkTheme(),
      themeMode: themeProvider.themeMode,
      locale: languageProvider.locale,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
