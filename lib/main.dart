import 'package:flutter/material.dart';
import 'package:payflow/env/env.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  loadEnv();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Payflow Sandbox',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Env Sandbox')
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Environment: ${env.environment.name}'),
            Text('API Base URL: ${env.apiBaseUrl}'),
            Text('Verbose Logs: ${env.enableVerboseLogs}'),
            Text('Allow Mock Data: ${env.allowMockData}'),
          ],
        ),
      )
    );
  }
}