import 'package:flutter/material.dart';

class WeatherVisuals {
  final String label;
  final IconData icon;
  final List<Color> gradientColors;

  const WeatherVisuals({
    required this.label,
    required this.icon,
    required this.gradientColors,
  });
}

WeatherVisuals mapWmoCode(int code, {bool isDay = true}) {
  if (!isDay && (code == 0 || code == 1 || code == 2)) {
    return WeatherVisuals(
      label: code == 0 ? 'Clear Night' : 'Partly Cloudy',
      icon: code == 0 ? Icons.nightlight_round : Icons.nights_stay_rounded,
      gradientColors: const [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
    );
  }

  return switch (code) {
    0 => const WeatherVisuals(
      label: 'Clear Sky',
      icon: Icons.wb_sunny_rounded,
      gradientColors: [Color(0xFF2980B9), Color(0xFF6DD5FA)],
    ),
    1 || 2 => const WeatherVisuals(
      label: 'Partly Cloudy',
      icon: Icons.wb_cloudy_rounded,
      gradientColors: [Color(0xFF3A7BD5), Color(0xFF3A6073)],
    ),
    3 => const WeatherVisuals(
      label: 'Overcast',
      icon: Icons.cloud_rounded,
      gradientColors: [Color(0xFF4B6CB7), Color(0xFF182848)],
    ),
    45 || 48 => const WeatherVisuals(
      label: 'Foggy',
      icon: Icons.foggy,
      gradientColors: [Color(0xFF606C88), Color(0xFF3F4C6B)],
    ),
    51 || 53 || 55 || 56 || 57 => const WeatherVisuals(
      label: 'Drizzle',
      icon: Icons.grain_rounded,
      gradientColors: [Color(0xFF373B44), Color(0xFF4286F4)],
    ),
    61 || 63 || 65 || 66 || 67 => const WeatherVisuals(
      label: 'Rain',
      icon: Icons.water_drop_rounded,
      gradientColors: [Color(0xFF1E3C72), Color(0xFF2A5298)],
    ),
    71 || 73 || 75 || 77 || 85 || 86 => const WeatherVisuals(
      label: 'Snow',
      icon: Icons.ac_unit_rounded,
      gradientColors: [Color(0xFF83A4D4), Color(0xFFB6FBFF)],
    ),
    80 || 81 || 82 => const WeatherVisuals(
      label: 'Rain Showers',
      icon: Icons.umbrella_rounded,
      gradientColors: [Color(0xFF141E30), Color(0xFF243B55)],
    ),
    95 || 96 || 99 => const WeatherVisuals(
      label: 'Thunderstorm',
      icon: Icons.thunderstorm_rounded,
      gradientColors: [Color(0xFF141E30), Color(0xFF2C1654)],
    ),
    _ => const WeatherVisuals(
      label: 'Fair',
      icon: Icons.wb_sunny_outlined,
      gradientColors: [Color(0xFF2980B9), Color(0xFF6DD5FA)],
    ),
  };
}