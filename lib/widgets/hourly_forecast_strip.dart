import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/weather_code_mapper.dart';
import '../models/weather_model.dart';
import '../providers/weather_provider.dart';

class HourlyForecastStrip extends StatelessWidget {
  final List<HourlyPoint> hourly;

  const HourlyForecastStrip({super.key, required this.hourly});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.access_time_rounded, size: 16, color: Colors.white70),
              SizedBox(width: 6),
              Text(
                'HOURLY FORECAST',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.1,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 105,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: hourly.length,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final item = hourly[index];
                final isNow = index == 0;
                final isDayHour = item.time.hour >= 6 && item.time.hour < 19;
                final visuals = mapWmoCode(item.weatherCode, isDay: isDayHour);
                final timeLabel = isNow ? 'Now' : DateFormat('ha').format(item.time);

                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      timeLabel,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isNow ? FontWeight.bold : FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Icon(visuals.icon, size: 28, color: Colors.white),
                    Text(
                      '${provider.formatTemp(item.temp).round()}°',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}