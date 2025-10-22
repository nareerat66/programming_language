import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:programming_language_app/screens/favorites_screen.dart';
import 'package:provider/provider.dart';

import './providers/language_provider.dart';
import './screens/welcome_screen.dart';
import './screens/language_list_screen.dart';
import './screens/add_edit_language_screen.dart';
import './screens/language_detail_screen.dart';
import './screens/settings_screen.dart';

// Change main to be async and ensure Flutter is initialized
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ... The rest of your MyApp build method remains the same
    final textTheme = GoogleFonts.latoTextTheme();
    final largertextTheme = textTheme.copyWith(
      headlineSmall: textTheme.headlineSmall?.copyWith(fontSize: 26),
      bodyLarge: textTheme.bodyLarge?.copyWith(fontSize: 18),
      bodyMedium: textTheme.bodyMedium?.copyWith(fontSize: 16),
      labelLarge: textTheme.labelLarge?.copyWith(fontSize: 18),
    ).apply(
      bodyColor: const Color.fromARGB(255, 66, 66, 66),
      displayColor: const Color.fromARGB(255, 66, 66, 66),
    );
    return ChangeNotifierProvider(
      create: (ctx) => LanguageProvider(),
      child: MaterialApp(
        title: 'Programming Languages',
        theme: ThemeData(
          textTheme: largertextTheme,
          fontFamily: largertextTheme.bodyLarge?.fontFamily,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 133, 50, 50),
            primary: const Color.fromARGB(255, 133, 50, 50),
            background: const Color.fromARGB(255, 255, 230, 225),
            surface: Colors.white,
            onPrimary: Colors.white,
            onSecondary: const Color.fromARGB(255, 61, 61, 61),
            onBackground: const Color.fromARGB(255, 66, 66, 66),
            onSurface: const Color.fromARGB(255, 66, 66, 66),
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: const Color.fromARGB(255, 122, 42, 42),
            foregroundColor: Color.fromARGB(255, 241, 236, 236),
            elevation: 0,
            titleTextStyle: largertextTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 241, 236, 236),
            ),
          ),
          cardTheme: const CardThemeData(
            color: Colors.white,
            elevation: 4,
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15)),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFA4A4),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              textStyle: largertextTheme.labelLarge?.copyWith(fontSize: 18),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFFFFFFFF),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            prefixIconColor: const Color(0xFFFFA4A4),
            labelStyle: largertextTheme.bodyLarge?.copyWith(
              color: Colors.grey[600]
            ),
          ),
          useMaterial3: true,
        ),
        home: const WelcomeScreen(),
        routes: {
          LanguageListScreen.routeName: (ctx) => const LanguageListScreen(),
          AddEditLanguageScreen.routeName: (ctx) => const AddEditLanguageScreen(),
          LanguageDetailScreen.routeName: (ctx) => const LanguageDetailScreen(),
          FavoritesScreen.routeName: (ctx) => const FavoritesScreen(),
          SettingsScreen.routeName: (ctx) => const SettingsScreen(),
        },
      ),
    );
  }
}