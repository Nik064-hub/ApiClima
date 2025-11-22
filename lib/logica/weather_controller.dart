import 'package:flutter/foundation.dart';
import '../api/weather_api.dart';
import '../data/favorites_service.dart';
import '../data/weather.dart';

class WeatherController extends ChangeNotifier {
  WeatherController({
    required this.api,
    required this.favoritesService,
  });

  final WeatherApi api;
  final FavoritesService favoritesService;

  Weather? weather;
  bool isLoading = false;
  String? errorMessage;
  List<String> favorites = [];

  Future<void> init() async {
    await loadFavorites();
  }

  Future<void> loadFavorites() async {
    favorites = await favoritesService.getFavorites();
    notifyListeners();
  }

  Future<void> searchWeather(String city) async {
    if (city.trim().isEmpty) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await api.fetchWeather(city.trim());
      weather = result;
    } catch (e) {
      // Preserve the actual exception message to aid debugging
      final msg = e.toString();
      errorMessage = 'No se pudo obtener el clima. $msg';
      // Also print to console so a developer can see stack/trace in logs
      // ignore: avoid_print
      print('WeatherController.searchWeather error: $msg');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addFavoriteCurrentCity() async {
    if (weather == null) return;
    await favoritesService.saveFavorite(weather!.cityName);
    await loadFavorites();
  }

  Future<void> removeFavorite(String city) async {
    await favoritesService.removeFavorite(city);
    await loadFavorites();
  }
}
