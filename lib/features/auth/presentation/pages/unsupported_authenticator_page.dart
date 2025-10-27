import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';

class UnsupportedAuthenticatorPage extends StatefulWidget {
  const UnsupportedAuthenticatorPage({super.key});

  @override
  State<UnsupportedAuthenticatorPage> createState() =>
      _UnsupportedAuthenticatorPageState();
}

class _UnsupportedAuthenticatorPageState
    extends State<UnsupportedAuthenticatorPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unsupported Authenticator')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${state.nextAuthenticator}',
                  style: Theme.of(context).textTheme.headlineLarge,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 12),
                Text(
                  'This Authenticator type is still not supported by the Application',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text('Back to Login'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
