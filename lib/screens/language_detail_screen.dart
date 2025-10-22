import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/language_provider.dart';

class LanguageDetailScreen extends StatelessWidget {
  static const routeName = '/language-detail';
  const LanguageDetailScreen({super.key});

  Widget _buildDetailCard(
      BuildContext context, IconData icon, String title, String subtitle) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Icon(icon, color: const Color.fromARGB(179, 0, 0, 0), size: 30),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageId = ModalRoute.of(context)!.settings.arguments as String;
    final loadedLanguage =
        Provider.of<LanguageProvider>(context, listen: false)
            .findById(languageId);

    return Scaffold(
      appBar: AppBar(
        title: Text(loadedLanguage.name),
        backgroundColor: const Color(0xFF6A4747),
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A4747),
              Color(0xFFDBC7C5),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailCard(context, Icons.person_outline, 'Creator',
                    loadedLanguage.creator),
                const SizedBox(height: 12),
                _buildDetailCard(
                    context,
                    Icons.calendar_today_outlined,
                    'Year',
                    loadedLanguage.year.toString()),
                const SizedBox(height: 12),
                _buildDetailCard(context, Icons.category_outlined, 'Type',
                    loadedLanguage.type),
                const SizedBox(height: 12),
                _buildDetailCard(
                    context,
                    Icons.description_outlined,
                    'Description',
                    loadedLanguage.description),
                const SizedBox(height: 20),
                if (loadedLanguage.codeSample.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Code Sample',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 0, 0, 0),
                              )),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(0, 0, 0, 0),
                          borderRadius: BorderRadius.circular(15),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.5)),
                        ),
                        child: Text(
                          loadedLanguage.codeSample,
                          style: GoogleFonts.sourceCodePro(
                            color: const Color.fromARGB(255, 0, 0, 0),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}