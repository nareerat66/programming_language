import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import './language_list_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.background,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/coding_logo.png', 
                  height: 180,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.code, 
                      size: 180,
                      color: const Color.fromARGB(255, 43, 37, 37), 
                    );
                  },
                ),
                const SizedBox(height: 30),
                Text(
                  'Programming Languages',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 43, 37, 37),
                  ),
                ),
                const SizedBox(height: 60),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed(LanguageListScreen.routeName);
                  },
                  icon: const Icon(Icons.arrow_forward_ios, size: 18),
                  label: Text(
                    'Get Started',
                     style: GoogleFonts.lato(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
                    foregroundColor: const Color.fromARGB(255, 43, 37, 37), 
                    side: BorderSide(color: Color.fromARGB(255, 255, 230, 225), width: 2.5), 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                )
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}

