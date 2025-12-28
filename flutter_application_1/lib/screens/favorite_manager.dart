import 'package:flutter/material.dart';

class FavoriteManager extends ChangeNotifier {
  static final FavoriteManager _instance = FavoriteManager._internal();
  factory FavoriteManager() => _instance;
  FavoriteManager._internal();

  final List<Map<String, dynamic>> _favoriteItems = [];

  List<Map<String, dynamic>> get favoriteItems =>
      List.unmodifiable(_favoriteItems);

  bool isFavorite(String title) {
    return _favoriteItems.any((item) => item['title'] == title);
  }

  void toggleFavorite(Map<String, dynamic> item) {
    final index = _favoriteItems.indexWhere(
      (fav) => fav['title'] == item['title'],
    );

    if (index != -1) {
      _favoriteItems.removeAt(index);
    } else {
      _favoriteItems.add(item);
    }
    notifyListeners();
  }

  void removeFavorite(String title) {
    _favoriteItems.removeWhere((item) => item['title'] == title);
    notifyListeners();
  }

  void clearFavorites() {
    _favoriteItems.clear();
    notifyListeners();
  }
}
