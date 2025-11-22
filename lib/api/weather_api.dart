import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/weather.dart';

class WeatherApi {
  static const String _baseUrl = 'api.openweathermap.org';
  static const String _path = '/data/2.5/weather';

  // NOTE: API key hard-coded per request. For production keep keys out of source control.
  // Using the provided endpoint and API key.
  static const String apiKey = 'ce6801200e9188412842c761f5ebe1af';

  Future<Weather> fetchWeather(String city) async {
    final uri = Uri.https(_baseUrl, _path, {
      'q': city,
      'appid': apiKey,
      'units': 'metric',
      'lang': 'es',
    });

    if (apiKey.isEmpty) {
      throw Exception('API key no proporcionada. Define OPENWEATHER_API_KEY con --dart-define.');
    }

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return Weather.fromJson(data);
    } else {
      // Include response body in the exception to help debugging (e.g., invalid API key)
      throw Exception('Error al obtener el clima (${response.statusCode}): ${response.body}');
    }
  }
}
