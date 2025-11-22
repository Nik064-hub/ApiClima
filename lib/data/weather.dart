class Weather {
  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  final double feelsLike;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.feelsLike,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weatherList = json['weather'] as List<dynamic>;
    final weather0 = weatherList.isNotEmpty ? weatherList.first as Map<String, dynamic> : <String, dynamic>{};

    return Weather(
      cityName: json['name']?.toString() ?? 'Desconocida',
      temperature: (main['temp'] as num).toDouble(),
      description: weather0['description']?.toString() ?? 'Sin descripción',
      humidity: (main['humidity'] as num).toInt(),
      feelsLike: (main['feels_like'] as num).toDouble(),
    );
  }
}
