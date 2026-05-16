import 'package:flutter/material.dart';

class WeatherBackground extends StatelessWidget {
  final String condition;
  final int sunrise;
  final int sunset;
  final Widget child;

  const WeatherBackground({
    super.key,
    required this.condition,
    required this.sunrise,
    required this.sunset,
    required this.child,
  });

  List<Color> get _gradientColors {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final isNight = now < sunrise || now > sunset;

    if(isNight){
      return [const Color(0xFF0D1B2A), const Color(0xFF4FC3F7)];
    }
    switch(condition) {
      case 'Clear': return [const Color(0xFF87CEEB), const Color(0xFF4FC3F7)];
      case 'Clouds': return [const Color(0xFF90A4AE), const Color(0xFFB0BEC5)];
      case 'Rain':
      case 'Drizzle': return [const Color(0xFF37474F), const Color(0xFF546E7A)];
      case 'Thunderstorm': return [const Color(0xFF1A1A2E), const Color(0xFF16213E)];
      case 'Snow': return [const Color(0xFFE3F2FD), const Color(0xFFBBDEFB)];
      case 'Mist':
      case 'Fog':
      case 'Haze': return [const Color(0xFFB0BEC5), const Color(0xFF90A4AE)];
      default: return [const Color(0xFF64B5F6), const Color(0xFF42A5F5)];
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(seconds: 1),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _gradientColors,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: child,
    );
  }
}