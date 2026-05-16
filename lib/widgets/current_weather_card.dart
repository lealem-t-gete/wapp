import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'weather_stat_item.dart';

class CurrentWeatherCard  extends StatelessWidget{
  const CurrentWeatherCard({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final data = provider.weatherData;
    final symbol = provider.unitSymbol;
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            '${data?.cityName}, ${data?.country}',
            style: const TextStyle(color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            data!.description.toUpperCase(),
            style: const TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1.5),
          ),
          const SizedBox(height: 16),
          Image.network(
            data.iconUrl,
            width: 100,
            height: 100,
            errorBuilder: (_, __, ___) => const Icon(Icons.cloud, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            '${data.temperature.round()}$symbol',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 72,
              fontWeight: FontWeight.w200,
            ),
          ),
          Text(
            'H: ${data.tempMax.round()}$symbol L: ${data.tempMin.round()}$symbol',
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 20),
          Divider(color: Colors.white.withOpacity(0.3)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              WeatherStatItem(
                icon: Icons.water_drop,
                value: '${data.humidity}%',
                label: 'Humidity',
              ),
              WeatherStatItem(
                icon: Icons.air,
                value: '${data.windSpeed.toStringAsFixed(1)} m/s',
                label: 'Wind',
              ),
              WeatherStatItem(
                icon: Icons.compress,
                value: '${data.pressure} hPa',
                label: 'Pressure',
              ),
            ],
          ),
        ],
      ),
    );

  }
}