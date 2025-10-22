import 'package:flutter/material.dart';
import '../models/programming_language.dart';
import '../helpers/db_helper.dart';

class LanguageProvider with ChangeNotifier {
  List<ProgrammingLanguage> _languages = [];

  String _searchQuery = '';

  void searchLanguages(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> toggleFavoriteStatus(String id) async {
    final langIndex = _languages.indexWhere((lang) => lang.id == id);
    if (langIndex >= 0) {
      final lang = _languages[langIndex];
      lang.isFavorite = !lang.isFavorite;
      notifyListeners();
      await DBHelper.update(lang.id, {
        'isFavorite': lang.isFavorite ? 1 : 0,
      });
    }
  }

  Future<void> clearAllLanguages() async {
    await DBHelper.clearAll();
    _languages = [];
    notifyListeners();
  }

  List<ProgrammingLanguage> get languages {
    if (_searchQuery.isEmpty) {
      return [..._languages];
    }
    return _languages
        .where((lang) =>
            lang.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            lang.creator.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  ProgrammingLanguage findById(String id) {
    return _languages.firstWhere((lang) => lang.id == id);
  }

  Future<void> addLanguage(ProgrammingLanguage language) async {
    final newLanguage = ProgrammingLanguage(
      id: DateTime.now().toIso8601String(), // Use a unique ID
      name: language.name,
      creator: language.creator,
      year: language.year,
      type: language.type,
      description: language.description,
      codeSample: language.codeSample,
    );
    _languages.add(newLanguage);
    notifyListeners();
    await DBHelper.insert(newLanguage.toMap());
  }

  Future<void> updateLanguage(ProgrammingLanguage newLanguage) async {
    final langIndex =
        _languages.indexWhere((lang) => lang.id == newLanguage.id);
    if (langIndex >= 0) {
      _languages[langIndex] = newLanguage;
      notifyListeners();
      await DBHelper.update(newLanguage.id, newLanguage.toMap());
    }
  }

  Future<void> deleteLanguage(String id) async {
    _languages.removeWhere((lang) => lang.id == id);
    notifyListeners();
    await DBHelper.delete(id);
  }

  Future<void> fetchAndSetLanguages() async {
    final dataList = await DBHelper.getData();
    _languages =
        dataList.map((item) => ProgrammingLanguage.fromMap(item)).toList();
    notifyListeners();
  }
}
