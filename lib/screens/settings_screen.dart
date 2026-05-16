import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
          children: [
            SwitchListTile(
              title: const Text('Temperature Unit'),
              subtitle: Text(
                provider.isCelsius ? 'Celsius (°C)' : 'Fahrenheit (°F)',
              ),
              secondary: const Icon(Icons.thermostat),
              value: provider.isCelsius,
              onChanged: (_) => context.read<WeatherProvider>().toggleUnits(),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('About'),
              subtitle: const Text(
                'How is The Weather \nData from OpenWeatherMap',
              ),
            ),
          ],
      ),
    );
  }
}