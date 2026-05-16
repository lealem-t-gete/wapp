import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'forecast_card.dart';

class ForecastStrip extends StatelessWidget {
  const ForecastStrip({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    if (provider.forecast!.isEmpty) return const SizedBox.shrink();
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
                      '5-DAY FORECAST',
                  style: TextStyle(color: Colors.white70, fontSize: 12,
                  letterSpacing: 1.5, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: provider.forecast?.length,
              itemBuilder: (_, i) => ForecastCard(
                item: provider.forecast![i],
                unitSymbol: provider.unitSymbol,
              ),
            ),
          ),
        ],
    );
  }
}