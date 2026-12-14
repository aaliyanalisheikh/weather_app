class CityResult {
  final String name;
  final String country;
  final String? admin1;
  final double latitude;
  final double longitude;

  CityResult({
    required this.name,
    required this.country,
    this.admin1,
    required this.latitude,
    required this.longitude,
  });

  String get displayName {
    if (admin1 != null && admin1!.isNotEmpty) {
      return '$name, $admin1, $country';
    }
    return '$name, $country';
  }

  factory CityResult.fromJson(Map<String, dynamic> json) {
    return CityResult(
      name: json['name'] as String,
      country: (json['country'] ?? '') as String,
      admin1: json['admin1'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}