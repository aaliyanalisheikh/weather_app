import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city_result.dart';
import '../models/weather_model.dart';

class WeatherService {
  Future<WeatherData> fetchWeather(double lat, double lon) async {
    final uri = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$lat&longitude=$lon'
      '&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,weather_code,wind_speed_10m,surface_pressure'
      '&hourly=temperature_2m,weather_code'
      '&daily=weather_code,temperature_2m_max,temperature_2m_min,uv_index_max'
      '&timezone=auto',
    );

    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load weather data');
    }
    return WeatherData.fromJson(jsonDecode(response.body));
  }

  Future<List<CityResult>> searchCities(String query) async {
    if (query.trim().isEmpty) return [];

    final uri = Uri.parse(
      'https://geocoding-api.open-meteo.com/v1/search'
      '?name=${Uri.encodeComponent(query)}&count=10&language=en&format=json',
    );

    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to search cities');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final results = data['results'] as List<dynamic>?;
    if (results == null) return [];

    return results
        .map((e) => CityResult.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
