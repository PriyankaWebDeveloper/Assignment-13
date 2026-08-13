
class MainWeatherData {
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int humidity;

  MainWeatherData({
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.humidity,
  });
  MainWeatherData.fromJson(Map<String, dynamic> json)
    : temperature = json['temp'].toDouble(),
      feelsLike = json['feels_like'].toDouble(),
      tempMin = json['temp_min'].toDouble(),
      tempMax = json['temp_max'].toDouble(),
      pressure = json['pressure'],
      humidity = json['humidity'];
}
