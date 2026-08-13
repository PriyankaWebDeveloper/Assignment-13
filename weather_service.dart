// this will provide the data
import 'dart:convert';

import 'package:weather_app/models/weather_models.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  // write constant values - API Key, URLs, const child or const objects
  // functions will be written here
  // functions will be written first and then constanst values
  final String baseUrl = "https://api.openweathermap.org/data/2.5";
  final String apiId = "eb25b97fd2af20fb99910d7c0db4530b";
  Future<WeatherModel?> getWeatherData(
    String cityName,
  ) async // marked asynchronized functions with async
  {
    //Q. what i need ?
    //URL // url needs >> response
    //response (JSON) >> response will give weatherdata
    //conditionaly data fetch and its status is equally to 200 or 201
    //read the API documentation and find good API key//

    try {
      String url = '$baseUrl/weather?q=$cityName&appid=$apiId';
      http.Response response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        // sucess state (data is there)
        jsonDecode(response.body); // the entire json code
        // click on jsonDecode >> bulb >> dart:converter (first option)
        var jsonData = jsonDecode(response.body);

        return WeatherModel.fromJson(jsonData);
      } else {
        throw Exception("Failed to load the weather data");
        // status code is not equally to 200 status
      }
    } catch (e) {
      throw Exception("Error : $e");
    }
  }
}
