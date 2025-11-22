import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'email_otp_page.dart';
import 'username_and_password_page.dart';
import 'unsupported_authenticator_page.dart';
import 'identifier_first_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.authInProgress) {
            if (state.nextAuthenticator == 'Username & Password') {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => UsernameAndPasswordPage()),
              );
            } else if (state.nextAuthenticator == 'Email OTP') {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => EmailOtpPage()));
            } else if (state.nextAuthenticator == 'Identifier First') {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => IdentifierFirstPage()));
            } else {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => UnsupportedAuthenticatorPage(),
                ),
              );
            }
          } else if (state.status == AuthStatus.authenticated) {
            Navigator.of(context).popUntil((route) => route.isFirst);
            Navigator.of(context).pushReplacementNamed('/weather');
          } else if (state.status == AuthStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? 'Login failed')),
            );
          }
        },
        builder: (context, state) {
          if (state.status == AuthStatus.loading) {
            return Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome!\nLog in to see what\'s the weather like today.',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    context.read<AuthBloc>().add(AuthInitiated());
                  },
                  child: const Text('Login'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
