import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/language_provider.dart';
import './language_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  static const routeName = '/favorites';
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Languages'),
        backgroundColor: const Color(0xFF6A4747),
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A4747), Color(0xFFDBC7C5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Consumer<LanguageProvider>(
          builder: (ctx, languageProvider, ch) {
            final favLanguages = languageProvider.languages
                .where((lang) => lang.isFavorite!)
                .toList();

            if (favLanguages.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.favorite_border,
                        size: 80, color: Colors.white54),
                    const SizedBox(height: 16),
                    Text(
                      'You have no favorites yet.',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              itemCount: favLanguages.length,
              itemBuilder: (ctx, i) {
                final language = favLanguages[i];
                return Card(
                  color: Colors.transparent,
                  elevation: 0,
                  margin:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.white.withOpacity(0.5), width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white, 
                          width: 2.0,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          language.name.substring(0, 1),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white, 
                            fontSize: 20, 
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      language.name,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(language.creator,
                        style: const TextStyle(color: Colors.white70)),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Color.fromARGB(255, 146, 0, 0)),
                      onPressed: () {
                        // กดเพื่อลบออกจากรายการโปรด
                        languageProvider.toggleFavoriteStatus(language.id);
                      },
                    ),
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        LanguageDetailScreen.routeName,
                        arguments: language.id,
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}