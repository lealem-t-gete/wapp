import 'package:flutter/material.dart';

class WeatherStatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const WeatherStatItem({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.color = Colors.white,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 4),
        Text(value,
            style: TextStyle(color: color,
                fontWeight: FontWeight.bold, fontSize: 13)
        ),
        Text(label,
            style: TextStyle(color: color.withOpacity(0.7), fontSize: 11),
        ),
      ],
    );
  }
}