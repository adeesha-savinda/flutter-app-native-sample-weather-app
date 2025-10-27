import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_state.dart';
import 'features/weather/presentation/pages/weather_page.dart';
import 'theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: AppTheme.theme,
      home: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          // Check authentication status on app start
          if (state.status == AuthStatus.initial) {
            // context.read<AuthBloc>().add(AuthStatusChecked());
            // return const Scaffold(
            //   body: Center(child: CircularProgressIndicator()),
            // );
          }

          if (state.status == AuthStatus.authenticated) {
            // return const WeatherPage();
          }

          return const LoginPage();
        },
      ),
      routes: {
        '/login': (context) => const LoginPage(),
        '/weather': (context) => const WeatherPage(),
      },
    );
  }
}
