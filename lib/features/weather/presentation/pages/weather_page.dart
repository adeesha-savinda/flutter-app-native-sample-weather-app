import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_state.dart';
import '../bloc/weather_event.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  void initState() {
    super.initState();
    // Fetch weather when page loads
    context.read<WeatherBloc>().add(FetchWeather('Bangalore'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // context.read<AuthBloc>().add(LogoutRequested());
              Navigator.of(context).pushReplacementNamed('/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<WeatherBloc, WeatherState>(
                builder: (context, state) {
                  if (state.status == WeatherStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.status == WeatherStatus.loaded) {
                    final weather = state.weather!;
                    return Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined),
                              const SizedBox(width: 4),
                              Text(
                                weather.cityName,
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineLarge,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                weather.temperature.toStringAsFixed(1),
                                style: Theme.of(context).textTheme.displayLarge,
                              ),
                              Text(
                                '°C',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Image.network(
                                'https://openweathermap.org/img/wn/${weather.icon}.png',
                              ),
                              const SizedBox(width: 8),
                              Text(
                                // Capitalizing the first letter of description
                                weather.description[0].toUpperCase() +
                                    weather.description.substring(1),
                                style: const TextStyle(fontSize: 20),
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      const Text('High'),
                                      const Icon(Icons.arrow_upward),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${weather.highTemperature.toStringAsFixed(1)}°C',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineLarge,
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      const Text('Low'),
                                      const Icon(Icons.arrow_downward),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${weather.lowTemperature.toStringAsFixed(1)}°C',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineLarge,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      const Text('Humidity'),
                                      const Icon(Icons.water_drop_outlined),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${weather.humidity}%',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineLarge,
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      const Text('Wind Speed'),
                                      const Icon(Icons.air_outlined),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${weather.windSpeed.toStringAsFixed(1)} m/s',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineLarge,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  } else if (state.status == WeatherStatus.error) {
                    return Center(child: Text('Error: ${state.errorMessage}'));
                  }
                  return const Center(
                    child: Text('Search for a city to see the weather'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Refresh weather data
          context.read<WeatherBloc>().add(FetchWeather('Bangalore'));
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
