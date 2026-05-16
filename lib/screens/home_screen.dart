import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_background.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/forecast_strip.dart';
import '../widgets/search_bar_widget.dart';
import 'settings_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
// Determine which body to show
    Widget body;
    if (provider.isLoading) {
      body = const Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          CircularProgressIndicator(color: Colors.white),
          SizedBox(height: 16),
          Text("Fetching weather...",
              style: TextStyle(color: Colors.white70)),
        ]),
      );
    } else if (provider.weatherData == null) {
      body = Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.cloud_off, size: 64, color: Colors.white54),
          const SizedBox(height: 16),
          Text(
            provider.errorMesage ?? 'No data. Pull down to retry.',
            style: const TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => provider.fetchWeather(),
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ]),
      );
    } else {
      body = RefreshIndicator(
          color: Colors.white,
          backgroundColor: Colors.blueGrey,
          onRefresh: () => provider.fetchWeather(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 16),
                const CurrentWeatherCard(),
                const SizedBox(height: 8),
                const ForecastStrip(),
                const SizedBox(height: 24),
              ],
            ),
          ),
      );
    }
// Wrap everything in the dynamic background
    return WeatherBackground(
      condition: provider.weatherData?.condition ?? "Clear",
      sunrise: provider.weatherData?.sunrise ?? 0,
      sunset: provider.weatherData?.sunset ?? 0,
      child: Scaffold(
        backgroundColor: Colors.transparent, // let background show through
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            provider.weatherData?.cityName ?? 'Weather',
            style: const TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold),
          ),
          actions: [
            const SearchBarWidget(),
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(
                      builder: (_) => const SettingsScreen())),
            ),
          ],
        ),
        body: body,
      ),
    );
  }
}