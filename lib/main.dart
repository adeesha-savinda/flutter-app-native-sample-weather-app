import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/core/api/auth_client.dart';
import 'package:weather_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:weather_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:weather_app/features/auth/presentation/bloc/auth_bloc.dart';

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

  final authRemoteDataSource = AuthRemoteDataSourceImpl(authClient: authClient);
  final authRepository = AuthRepositoryImpl(
    authRemoteDataSource: authRemoteDataSource,
  );

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(authRepository: authRepository),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
