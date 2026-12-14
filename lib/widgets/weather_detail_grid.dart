import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/weather_model.dart';
import '../providers/weather_provider.dart';

class WeatherDetailGrid extends StatelessWidget {
  final WeatherData weather;

  const WeatherDetailGrid({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    final items = [
      _MetricTileData(
        icon: Icons.thermostat_rounded,
        title: 'FEELS LIKE',
        value: '${provider.formatTemp(weather.feelsLike).round()}${provider.unitSymbol}',
      ),
      _MetricTileData(
        icon: Icons.water_drop_outlined,
        title: 'HUMIDITY',
        value: '${weather.humidity}%',
      ),
      _MetricTileData(
        icon: Icons.air_rounded,
        title: 'WIND',
        value: '${weather.windSpeed.round()} km/h',
      ),
      _MetricTileData(
        icon: Icons.wb_sunny_outlined,
        title: 'MAX UV INDEX',
        value: weather.uvIndexMax.toStringAsFixed(1),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.55,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(item.icon, size: 16, color: Colors.white70),
                  const SizedBox(width: 6),
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              Text(
                item.value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetricTileData {
  final IconData icon;
  final String title;
  final String value;

  _MetricTileData({
    required this.icon,
    required this.title,
    required this.value,
  });
}