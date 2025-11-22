import 'package:flutter/material.dart';
import '../../api/weather_api.dart';
import '../../data/favorites_service.dart';
import '../../logica/weather_controller.dart';
import '../widgets/weather_card.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final WeatherController _controller;
  final TextEditingController _cityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = WeatherController(
      api: WeatherApi(),
      favoritesService: FavoritesService(),
    );
    _controller.init();
  }

  @override
  void dispose() {
    _controller.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _goToFavorites() async {
    final selectedCity = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => FavoritesScreen(controller: _controller),
      ),
    );
    if (selectedCity != null && selectedCity.isNotEmpty) {
      _cityController.text = selectedCity;
      await _controller.searchWeather(selectedCity);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Clima - Deber 5'),
            actions: [
              IconButton(
                icon: const Icon(Icons.favorite),
                onPressed: _goToFavorites,
                tooltip: 'Favoritos',
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _cityController,
                        decoration: const InputDecoration(
                          labelText: 'Ciudad',
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (_) =>
                            _controller.searchWeather(_cityController.text),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _controller.isLoading
                          ? null
                          : () => _controller.searchWeather(_cityController.text),
                      child: const Text('Buscar'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (_controller.isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (_controller.errorMessage != null)
                  Text(
                    _controller.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  )
                else if (_controller.weather != null)
                  Column(
                    children: [
                      WeatherCard(weather: _controller.weather!),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: () => _controller.addFavoriteCurrentCity(),
                        icon: const Icon(Icons.favorite_border),
                        label: const Text('Agregar a favoritos'),
                      ),
                    ],
                  )
                else
                  const Text('Busca una ciudad para ver el clima.'),
              ],
            ),
          ),
        );
      },
    );
  }
}
