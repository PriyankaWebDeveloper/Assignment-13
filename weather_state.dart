import 'package:weather_app/models/weather_models.dart';

class WeatherState {
  final bool isLoading;
  final String errorMessage;
  final WeatherModel? weather;

  WeatherState({this.isLoading = false, this.errorMessage = '', this.weather});
  WeatherState copyWith({
    bool? isLoad,
    String? errorMessage,
    WeatherModel? weather,
  }) {
    return WeatherState(
      isLoading: isLoad ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      weather: weather ?? this.weather,
    );
  }
}
