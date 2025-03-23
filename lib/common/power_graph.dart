import 'package:flutter/material.dart';

class ForecastBar extends StatelessWidget {
  final int hour;
  final double forecastPower;
  final double maxPower;

  const ForecastBar({
    super.key,
    required this.hour,
    required this.forecastPower,
    this.maxPower = 5000,
  });

  @override
  Widget build(BuildContext context) {
    double barHeight = (forecastPower / maxPower) * 200;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Forecast Power Value (Top)
        Text(
          forecastPower.toStringAsFixed(0),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 4),
        // The Bar Representation
        Container(
          width: 30, // Bar width
          height: barHeight.clamp(10, 200), // Min height 10, max height 200
          decoration: BoxDecoration(
            color: Colors.blue, // Bar color
            borderRadius: BorderRadius.circular(5),
          ),
        ),

        const SizedBox(height: 4),
        // Hour Label (Bottom)
        Text('$hour', style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
