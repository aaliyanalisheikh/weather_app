class WeatherData {
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final double surfacePressure;
  final int weatherCode;
  final bool isDay;
  final double uvIndexMax;
  final List<HourlyPoint> hourly;
  final List<DailyPoint> daily;

  WeatherData({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.surfacePressure,
    required this.weatherCode,
    required this.isDay,
    required this.uvIndexMax,
    required this.hourly,
    required this.daily,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final hourlyJson = json['hourly'] as Map<String, dynamic>;
    final dailyJson = json['daily'] as Map<String, dynamic>;

    // Find current hour index so hourly strip starts from right now
    final currentTimeStr = current['time'] as String;
    final hourlyTimes = List<String>.from(hourlyJson['time']);
    final hourlyTemps = List<num>.from(hourlyJson['temperature_2m']);
    final hourlyCodes = List<num>.from(hourlyJson['weather_code']);

    int startIndex = hourlyTimes.indexWhere((t) => t.compareTo(currentTimeStr) >= 0);
    if (startIndex < 0) startIndex = 0;

    final List<HourlyPoint> next24Hours = [];
    for (int i = startIndex; i < hourlyTimes.length && next24Hours.length < 24; i++) {
      next24Hours.add(
        HourlyPoint(
          time: DateTime.parse(hourlyTimes[i]),
          temp: hourlyTemps[i].toDouble(),
          weatherCode: hourlyCodes[i].toInt(),
        ),
      );
    }

    final dailyTimes = List<String>.from(dailyJson['time']);
    final dailyMax = List<num>.from(dailyJson['temperature_2m_max']);
    final dailyMin = List<num>.from(dailyJson['temperature_2m_min']);
    final dailyCodes = List<num>.from(dailyJson['weather_code']);
    final dailyUv = List<num>.from(dailyJson['uv_index_max']);

    final List<DailyPoint> sevenDayList = List.generate(dailyTimes.length, (i) {
      return DailyPoint(
        date: DateTime.parse(dailyTimes[i]),
        maxTemp: dailyMax[i].toDouble(),
        minTemp: dailyMin[i].toDouble(),
        weatherCode: dailyCodes[i].toInt(),
      );
    });

    return WeatherData(
      temperature: (current['temperature_2m'] as num).toDouble(),
      feelsLike: (current['apparent_temperature'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).toInt(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      surfacePressure: (current['surface_pressure'] as num).toDouble(),
      weatherCode: (current['weather_code'] as num).toInt(),
      isDay: current['is_day'] == 1,
      uvIndexMax: dailyUv.isNotEmpty ? dailyUv.first.toDouble() : 0.0,
      hourly: next24Hours,
      daily: sevenDayList,
    );
  }
}

class HourlyPoint {
  final DateTime time;
  final double temp;
  final int weatherCode;

  HourlyPoint({
    required this.time,
    required this.temp,
    required this.weatherCode,
  });
}

class DailyPoint {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final int weatherCode;

  DailyPoint({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
  });
}