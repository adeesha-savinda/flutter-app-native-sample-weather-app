import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'core/api/auth_client.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/weather/data/repositories/weather_repository_impl.dart';
import 'features/weather/presentation/bloc/weather_bloc.dart';
import 'features/weather/data/datasources/weather_remote_data_source.dart';
import 'core/api/api_client.dart';

import 'app.dart';

void main() async {
  await dotenv.load(fileName: ".env");

  final httpClient = http.Client();
  const secureStorage = FlutterSecureStorage();

  // setup Auth Client
  final authClient = AuthClient(
    httpClient: httpClient,
    secureStorage: secureStorage,
  );

  // setup Api Client
  final apiClient = ApiClient(
    httpClient: httpClient,
    secureStorage: secureStorage,
  );

  // setup Atuh Repository
  final authRemoteDataSource = AuthRemoteDataSourceImpl(authClient: authClient);
  final authRepository = AuthRepositoryImpl(
    authRemoteDataSource: authRemoteDataSource,
  );

  // setup Weather Repository
  final weatherRemoteDataSource = WeatherRemoteDataSourceImpl(
    apiClient: apiClient,
  );
  final weatherRepository = WeatherRepositoryImpl(
    remoteDataSource: weatherRemoteDataSource,
  );

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(authRepository: authRepository),
        ),
        BlocProvider(
          create: (context) =>
              WeatherBloc(weatherRepository: weatherRepository),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
