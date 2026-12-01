
import 'package:flutter/material.dart';
import 'package:malika_assignment/features/About/views/about_view.dart';
import 'package:malika_assignment/features/Contact/views/contact_view.dart';
import 'package:malika_assignment/features/Home/views/home_view.dart';

import 'core/theme/m_colors.dart';


void main() {
  runApp(const MalikaApp());
}

class MalikaApp extends StatelessWidget {
  const MalikaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Malika',

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: MColors.background,

        colorScheme: ColorScheme.fromSeed(
          seedColor: MColors.primary,
          primary: MColors.primary,
          surface: MColors.background,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: MColors.primary,
          foregroundColor: MColors.white,
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: MColors.primary,
            foregroundColor: MColors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),

        bottomNavigationBarTheme:
            const BottomNavigationBarThemeData(
          backgroundColor: MColors.white,
          selectedItemColor: MColors.primary,
          unselectedItemColor: MColors.text,
          type: BottomNavigationBarType.fixed,
        ),
      ),

      initialRoute: '/home',

      routes: {
        '/home': (context) => HomeView(),
        '/about': (context) => AboutView(),
        '/contact': (context) => ContactView(),
      },
    );
  }
}
