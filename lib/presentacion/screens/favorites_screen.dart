import 'package:flutter/material.dart';
import '../../logica/weather_controller.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.controller});

  final WeatherController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final favorites = controller.favorites;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Ciudades favoritas'),
          ),
          body: favorites.isEmpty
              ? const Center(
                  child: Text('Aún no tienes ciudades favoritas.'),
                )
              : ListView.builder(
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final city = favorites[index];
                    return Dismissible(
                      key: ValueKey(city),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      secondaryBackground: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) => controller.removeFavorite(city),
                      child: ListTile(
                        title: Text(city),
                        onTap: () {
                          Navigator.pop(context, city);
                        },
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
