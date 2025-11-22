import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _keyFavorites = 'favorite_cities';

  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyFavorites);
    return list ?? <String>[];
  }

  Future<void> saveFavorite(String city) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getFavorites();
    if (!current.contains(city)) {
      current.add(city);
      await prefs.setStringList(_keyFavorites, current);
    }
  }

  Future<void> removeFavorite(String city) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getFavorites();
    current.remove(city);
    await prefs.setStringList(_keyFavorites, current);
  }
}
