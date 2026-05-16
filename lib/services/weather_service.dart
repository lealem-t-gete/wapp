import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants.dart';
import '../models/weather_data.dart';
import '../models/forecast_item.dart';

class WeatherService {

  Future<WeatherData> fetchCurrent({
    required String city,
    String units = 'metric',
  }) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$kApiKey&units=$units',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return WeatherData.fromJson(json);
    } else if (response.statusCode == 404) {
      throw Exception('City not found. Check the spelling and try again.');
    } else if (response.statusCode == 401) {
      throw Exception('Invalid API key. Check your constants.dart file.');
    } else {
      throw Exception('Weather service error. Status: ${response.statusCode}');
    }
  }

  Future<List<ForecastItem>> fetchForecast({
    required String city,
    String units = 'metric',
  }) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$kApiKey&units=$units',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Forecast error. Status: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> list = json['list'];

    return list
        .map((e) => ForecastItem.fromJson(e as Map<String, dynamic>))
        .where((item) => item.dateTime.hour == 12)
        .take(5)
        .toList();
  }

  Future<WeatherData> fetchByCoords({
    required double lat,
    required double lon,
    String units = 'metric',
  }) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$kApiKey&units=$units',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return WeatherData.fromJson(jsonDecode(response.body));
    }
    throw Exception('Geolocation weather error. Status: ${response.statusCode}');
  }
}