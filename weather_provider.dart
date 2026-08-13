import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/services/weather_state.dart';

class WeatherNotifier extends StateNotifier<WeatherState> {
  WeatherNotifier() : super(WeatherState());

  final WeatherService weatherService = WeatherService();

  Future<void> getWeather(String cityName) async {
    if (cityName.trim().isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please enter a city name.',
        weather: null,
      );
      return;
    }

    state = state.copyWith(isLoad: true, errorMessage: '', weather: null);

    try {
      final weather = await weatherService.getWeatherData(cityName);

      state = state.copyWith(isLoad: false, weather: weather);
    } catch (e) {
      state = state.copyWith(
        isLoad: false,
        weather: null,
        errorMessage: e.toString(),
      );
    }
  }
}

final weatherProvider = StateNotifierProvider<WeatherNotifier, WeatherState>(
  (ref) => WeatherNotifier(),
);
