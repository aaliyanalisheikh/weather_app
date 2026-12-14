import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/weather_code_mapper.dart';
import '../providers/weather_provider.dart';
import '../widgets/city_search_sheet.dart';
import '../widgets/daily_forecast_card.dart';
import '../widgets/hourly_forecast_strip.dart';
import '../widgets/weather_detail_grid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openSearchSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const CitySearchSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final weather = provider.weather;

    final visuals = weather != null
        ? mapWmoCode(weather.weatherCode, isDay: weather.isDay)
        : const WeatherVisuals(
      label: 'Loading...',
      icon: Icons.wb_sunny_rounded,
      gradientColors: [Color(0xFF1E3C72), Color(0xFF2A5298)],
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: visuals.gradientColors,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: GestureDetector(
            onTap: () => _openSearchSheet(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on_rounded, size: 20, color: Colors.white),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    provider.cityName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white70),
              ],
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'Use Current GPS Location',
              icon: const Icon(Icons.my_location_rounded, color: Colors.white),
              onPressed: () => provider.loadCurrentLocationWeather(),
            ),
            IconButton(
              tooltip: 'Search City',
              icon: const Icon(Icons.search_rounded, color: Colors.white),
              onPressed: () => _openSearchSheet(context),
            ),
            TextButton(
              onPressed: provider.toggleUnit,
              child: Text(
                provider.unitSymbol,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
        body: _buildBody(context, provider, visuals),
      ),
    );
  }

  Widget _buildBody(
      BuildContext context,
      WeatherProvider provider,
      WeatherVisuals visuals,
      ) {
    if (provider.isLoading && provider.weather == null) {
      return const Center(child: CircularProgressIndicator(color: Colors.white));
    }

    if (provider.errorMessage != null && provider.weather == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_rounded, size: 64, color: Colors.white70),
              const SizedBox(height: 16),
              Text(
                provider.errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: provider.refreshWeather,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final weather = provider.weather!;
    final todayHigh = weather.daily.isNotEmpty
        ? provider.formatTemp(weather.daily.first.maxTemp).round()
        : provider.formatTemp(weather.temperature).round();
    final todayLow = weather.daily.isNotEmpty
        ? provider.formatTemp(weather.daily.first.minTemp).round()
        : provider.formatTemp(weather.temperature).round();

    return RefreshIndicator(
      onRefresh: provider.refreshWeather,
      color: Colors.white,
      backgroundColor: Colors.black45,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          // Hero Current Weather Section
          Column(
            children: [
              Icon(visuals.icon, size: 78, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                '${provider.formatTemp(weather.temperature).round()}°',
                style: const TextStyle(
                  fontSize: 84,
                  fontWeight: FontWeight.w200,
                  height: 1.0,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                visuals.label,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'H: $todayHigh°   L: $todayLow°',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          HourlyForecastStrip(hourly: weather.hourly),
          const SizedBox(height: 16),
          DailyForecastCard(daily: weather.daily),
          const SizedBox(height: 16),
          WeatherDetailGrid(weather: weather),
        ],
      ),
    );
  }
}