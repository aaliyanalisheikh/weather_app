import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/weather_code_mapper.dart';
import '../models/weather_model.dart';
import '../providers/weather_provider.dart';

class DailyForecastCard extends StatelessWidget {
  final List<DailyPoint> daily;

  const DailyForecastCard({super.key, required this.daily});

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
              Icon(Icons.calendar_today_rounded, size: 16, color: Colors.white70),
              SizedBox(width: 6),
              Text(
                '7-DAY FORECAST',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.1,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...List.generate(daily.length, (index) {
            final day = daily[index];
            final visuals = mapWmoCode(day.weatherCode);
            final dayName = index == 0 ? 'Today' : DateFormat('EEE').format(day.date);

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 65,
                    child: Text(
                      dayName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Icon(visuals.icon, size: 24, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      visuals.label,
                      style: const TextStyle(fontSize: 14, color: Colors.white70),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '${provider.formatTemp(day.minTemp).round()}°',
                    style: const TextStyle(fontSize: 16, color: Colors.white60),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 40,
                    child: Text(
                      '${provider.formatTemp(day.maxTemp).round()}°',
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}