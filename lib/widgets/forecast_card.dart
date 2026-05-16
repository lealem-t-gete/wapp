import 'package:flutter/material.dart';
import '../models/forecast_item.dart';
class ForecastCard extends StatelessWidget {
  final ForecastItem item;
  final String unitSymbol;
  const ForecastCard({
    super.key, required this.item, required this.unitSymbol,
  });
  @override
  Widget build(BuildContext context) {
    final day = _dayName(item.dateTime.weekday);
    return Container(
        width: 80,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.25)),
        ),
        child: Column(children: [
            Text(day, style: const TextStyle(color: Colors.white70,
                fontSize: 12, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Image.network(item.iconUrl, width: 36, height: 36,
            errorBuilder: (_, __, ___) =>
            const Icon(Icons.cloud, color: Colors.white, size: 28)),
          const SizedBox(height: 8),
          Text(
            '${item.temperature.round()}$unitSymbol',
            style: const TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ]),
    );
  }
  String _dayName(int weekday) {
    const days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    return days[weekday - 1];
  }
}