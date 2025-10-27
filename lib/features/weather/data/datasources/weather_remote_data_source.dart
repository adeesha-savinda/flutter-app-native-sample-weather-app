import '../../../../core/api/api_client.dart';
import '../../domain/entities/weather.dart';
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<Weather> getWeather(String city);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final ApiClient apiClient;

  WeatherRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<Weather> getWeather(String city) async {
    final response = await apiClient.get('/weather', {
      'q': city,
      'units': 'metric',
    });
    return WeatherModel.fromJson(response);
  }
}
