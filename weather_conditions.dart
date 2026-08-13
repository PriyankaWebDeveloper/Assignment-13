class WeatherConditions {
  final String main;
  final String description;

  WeatherConditions({
    required this.main,
    required this.description,
  });

  factory WeatherConditions.fromJson(Map<String, dynamic> json) {
    final weather = json['weather'][0];

    return WeatherConditions(
      main: weather['main'] ?? '',
      description: weather['description'] ?? '',
    );
  }
}