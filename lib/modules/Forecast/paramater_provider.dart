import 'package:flutter_riverpod/flutter_riverpod.dart';

// Define a model for parameters
class Parameter {
  final String name;
  final String unit;

  Parameter({required this.name, required this.unit});
}

// Define a Riverpod provider that holds the list of parameters
final parameterProvider = Provider<List<Parameter>>((ref) {
  return [
    Parameter(name: 'Wind Speed', unit: 'mps'),
    Parameter(name: 'Temperature', unit: '\u00B0C'), // Degrees Celsius symbol
    Parameter(name: 'Solar Radiation', unit: 'Wpm\u00B2'),
    Parameter(name: 'Humidity', unit: '%'),
  ];
});

final parameterIndexProvider = StateProvider<int>((ref) => 0);
