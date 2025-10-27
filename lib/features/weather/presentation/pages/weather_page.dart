import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_state.dart';
import '../bloc/weather_event.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({Key? key}) : super(key: key);

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  void initState() {
    super.initState();
    // Fetch weather when page loads
    context.read<WeatherBloc>().add(FetchWeather('Colombo'));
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
              // Navigator.of(context).pushReplacementNamed('/login');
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
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            weather.cityName,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Image.network(
                            'https://openweathermap.org/img/wn/${weather.icon}@2x.png',
                          ),
                          Text(
                            '${weather.temperature.toStringAsFixed(1)}°C',
                            style: const TextStyle(fontSize: 48),
                          ),
                          Text(
                            weather.description,
                            style: const TextStyle(fontSize: 20),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  const Text('Humidity'),
                                  const Icon(Icons.water_drop),
                                  Text('${weather.humidity}%'),
                                ],
                              ),
                              Column(
                                children: [
                                  const Text('Wind Speed'),
                                  const Icon(Icons.air),
                                  Text('${weather.windSpeed} m/s'),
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
          context.read<WeatherBloc>().add(FetchWeather('Colombo'));
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
