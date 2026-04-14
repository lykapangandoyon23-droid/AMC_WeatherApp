
class Weather {
  final String main;
  final String description;
  final String icon;
  final double temp;
  final double tempMin;
  final double tempMax;
  final double feelsLike;
  final int pressure;
  final int humidity;
  final int visibility;
  final double windSpeed;
  final String country;
  final String cityName;

  Weather({
    required this.main,
    required this.description,
    required this.icon,
    required this.temp,
    required this.tempMin,
    required this.tempMax,
    required this.feelsLike,
    required this.pressure,
    required this.humidity,
    required this.visibility,
    required this.windSpeed,
    required this.country,
    required this.cityName,
  });

  // FACTORY CONSTRUCTOR - CORRECTED AND MADE ROBUST
  factory Weather.fromJson(Map<String, dynamic> json) {
    // Safely access potentially null nested maps by providing an empty map as a fallback.
    final weatherData = json['weather'] != null && (json['weather'] as List).isNotEmpty
        ? json['weather'][0] as Map<String, dynamic>
        : <String, dynamic>{};

    final mainData = json['main'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final windData = json['wind'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final sysData = json['sys'] as Map<String, dynamic>? ?? <String, dynamic>{};

    return Weather(
      // Now, access keys from the safe local variables.
      main: weatherData['main'] ?? '',
      description: weatherData['description'] ?? '',
      icon: weatherData['icon'] ?? '',
      temp: (mainData['temp'] as num?)?.toDouble() ?? 0.0,
      tempMin: (mainData['temp_min'] as num?)?.toDouble() ?? 0.0,
      tempMax: (mainData['temp_max'] as num?)?.toDouble() ?? 0.0,
      feelsLike: (mainData['feels_like'] as num?)?.toDouble() ?? 0.0,
      pressure: mainData['pressure'] ?? 0,
      humidity: mainData['humidity'] ?? 0,
      visibility: json['visibility'] ?? 0,
      windSpeed: (windData['speed'] as num?)?.toDouble() ?? 0.0,
      country: sysData['country'] ?? '',
      cityName: json['name'] ?? '',
    );
  }
}