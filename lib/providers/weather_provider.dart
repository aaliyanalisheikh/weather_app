import 'package:flutter/material.dart';
import '../models/city_result.dart';
import '../models/weather_model.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  final LocationService _locationService = LocationService();

  WeatherData? _weather;
  String _cityName = 'Islamabad';
  double _lat = 33.6844;
  double _lon = 73.0479;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isFahrenheit = false;

  WeatherData? get weather => _weather;
  String get cityName => _cityName;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isFahrenheit => _isFahrenheit;

  void toggleUnit() {
    _isFahrenheit = !_isFahrenheit;
    notifyListeners();
  }

  double formatTemp(double celsius) {
    return _isFahrenheit ? (celsius * 9 / 5) + 32 : celsius;
  }

  String get unitSymbol => _isFahrenheit ? '°F' : '°C';

  Future<void> loadCurrentLocationWeather() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final location = await _locationService.getCurrentLocation();
      _lat = location.latitude;
      _lon = location.longitude;
      _cityName = location.cityName;
      _weather = await _weatherService.fetchWeather(_lat, _lon);
    } catch (e) {

      try {
        _weather = await _weatherService.fetchWeather(_lat, _lon);
      } catch (apiError) {
        _errorMessage = apiError.toString().replaceFirst('Exception: ', '');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectCity(CityResult city) async {
    _lat = city.latitude;
    _lon = city.longitude;
    _cityName = city.name;
    await refreshWeather();
  }

  Future<void> refreshWeather() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _weather = await _weatherService.fetchWeather(_lat, _lon);
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<CityResult>> searchCities(String query) {
    return _weatherService.searchCities(query);
  }
}