class WeatrherModel {
  final double temperature;
  final int weatherCode;
  final double windSpeed;
  final int isDay;
  final int humidity;
  final String visibility;
  final Hourly hourly;

  WeatrherModel({
    required this.temperature,
    required this.weatherCode,
    required this.windSpeed,
    required this.isDay,
    required this.humidity,
    required this.visibility,
    required this.hourly,
  });
}

class Hourly {
  final List time;
  final List temperature;
  final List weatherCode;

  Hourly({
    required this.time,
    required this.temperature,
    required this.weatherCode,
  });
}
