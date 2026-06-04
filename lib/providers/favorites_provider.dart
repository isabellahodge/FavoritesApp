import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/sample_data.dart';

//File using Shared Preferences to save user preferences and settings

class FavoritesProvider extends ChangeNotifier {

  bool isDarkMode = false;

  final cities = sampleCities;
  final hobbies = sampleHobbies;
  final books = sampleBooks;

  FavoritesProvider() {
    loadFavorites();
  }

  //toggles update the favorited content and dark mode setting on the UI
  void toggleHobbyFavorite(int hobbyId) {
    final hobby = hobbies.firstWhere(
      (hobby) => hobby.id == hobbyId,
    );
    hobby.isFavorite = !hobby.isFavorite;

    saveFavorites();
    notifyListeners();
  }

  void toggleBookFavorite(int bookId) {
    final book = books.firstWhere(
      (book) => book.id == bookId,
    );
    book.isFavorite = !book.isFavorite;

    saveFavorites();
    notifyListeners();
  }

  void toggleDarkMode(bool value) {
    isDarkMode = value;
    saveDarkMode(isDarkMode);
    notifyListeners();
  }

  void toggleCityFavorite(int cityId) {
    final city = cities.firstWhere(
      (city) => city.id == cityId,
    );

    city.isFavorite = !city.isFavorite;

    saveFavorites();
    notifyListeners();
  }

  //adds dark mode preference so it persists on restart/reload
  Future<void> saveDarkMode(bool darkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', darkMode);
  }

  //adds favorited content to preference so it persists on restart/reload
  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final favoriteCityIds = cities
        .where((city) => city.isFavorite)
        .map((city) => city.id.toString())
        .toList();

    await prefs.setStringList(
      'favoriteCities',
      favoriteCityIds,
    );

    final favoriteHobbyIds = hobbies
        .where((hobby) => hobby.isFavorite)
        .map((hobby) => hobby.id.toString())
        .toList();

    await prefs.setStringList(
      'favoriteHobbies',
      favoriteHobbyIds,
    );

    final favoriteBookIds = books
        .where((book) => book.isFavorite)
        .map((book) => book.id.toString())
        .toList();

    await prefs.setStringList(
      'favoriteBooks',
      favoriteBookIds,
    );
  }

  //restores user preferences on restart/reload
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final favoriteCityIds = prefs.getStringList('favoriteCities') ?? [];
    final favoriteHobbyIds = prefs.getStringList('favoriteHobbies') ?? [];
    final favoriteBookIds = prefs.getStringList('favoriteBooks') ?? [];

    for (final city in cities) {
      city.isFavorite = favoriteCityIds.contains(city.id.toString());
    }

    for (final hobby in hobbies) {
      hobby.isFavorite = favoriteHobbyIds.contains(hobby.id.toString());
    }

    for (final book in books) {
      book.isFavorite = favoriteBookIds.contains(book.id.toString());
    }

    isDarkMode = prefs.getBool('darkMode') ?? false;

    notifyListeners();
  }

  //unfavorites all content from all categories
  Future<void> clearAllFavorites() async {
    for (final city in cities) {
      city.isFavorite = false;
    } 

    for (final hobby in hobbies) {
      hobby.isFavorite = false;
    } 

    for (final book in books) {
      book.isFavorite = false;
    } 
    await saveFavorites();
    notifyListeners();
  }
}