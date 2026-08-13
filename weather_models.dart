import 'package:weather_app/models/main_weatherdata.dart';
import 'package:weather_app/models/weather_conditions.dart';

class WindData {
  final double speed;
  final double deg;
  final double gust;

  WindData({
    required this.speed,
    required this.deg,
    required this.gust,
  });

  factory WindData.fromJson(Map<String, dynamic> json) {
    return WindData(
      speed: (json['speed'] as num).toDouble(),
      deg: (json['deg'] as num).toDouble(),
      gust: json['gust'] != null
          ? (json['gust'] as num).toDouble()
          : 0.0,
    );
  }
}

class WeatherModel {
  final String cityName;
  final String countryName;
  final WeatherConditions condition;
  final MainWeatherData main;
  final WindData wind;

  WeatherModel({
    required this.cityName,
    required this.countryName,
    required this.condition,
    required this.main,
    required this.wind,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'] ?? '',
      countryName: json['sys']['country'] ?? '',
      condition: WeatherConditions.fromJson(json),
      main: MainWeatherData.fromJson(json),
      wind: WindData.fromJson(json['wind']),
    );
  }
}