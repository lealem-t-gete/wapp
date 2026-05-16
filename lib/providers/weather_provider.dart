import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_data.dart';
import '../models/forecast_item.dart';
import '../services/weather_service.dart';
import 'package:geolocator/geolocator.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherData? weatherData;
  List<ForecastItem>? forecast = [];
  String currentCity = 'Addis Ababa';
  String units = 'metric';
  bool isLoading = false;
  String? errorMesage;

  bool get isCelsius => units == 'metric';
  String get unitSymbol => isCelsius ? '°C' : '°F';

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    currentCity = prefs.getString('city') ?? 'Addis Ababa';
    units = prefs.getString('units') ?? 'metric';
    await fetchWeather();
  }

  Future<void> fetchWeather({String? city}) async {
    if (city != null) currentCity = city;
    isLoading = true;
    errorMesage = null;
    notifyListeners();

    try {
      weatherData = await _service.fetchCurrent(
        city: currentCity,
        units: units,
      );
      forecast = await _service.fetchForecast(
        city: currentCity,
        units: units,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('city', currentCity);
    } catch (e) {
      errorMesage = e.toString().replaceFirst("Exception: ", "");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleUnits() async {
    units = isCelsius ? 'imperial' : 'metric';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('units', units);
    await fetchWeather();
  }

  Future<void> fetchByCoords(double lat, double lon) async {
    isLoading = true;
    errorMesage = null;
    notifyListeners();
    try {
      weatherData = await _service.fetchByCoords(
        lat: lat,
        lon: lon,
        units: units,
      );
      currentCity = weatherData!.cityName;
      forecast = await _service.fetchForecast(
        city: currentCity,
        units: units,
      );
    } catch (e) {
      errorMesage = e.toString().replaceFirst("Exception: ", "");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
