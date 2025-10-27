import 'package:equatable/equatable.dart';

class Weather extends Equatable {
  final String cityName;
  final double temperature;
  final double feelsLike;
  final double highTemperature;
  final double lowTemperature;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;

  const Weather({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.highTemperature,
    required this.lowTemperature,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
  });

  @override
  List<Object?> get props => [
    cityName,
    temperature,
    feelsLike,
    highTemperature,
    lowTemperature,
    description,
    icon,
    humidity,
    windSpeed,
  ];
}
