import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_provider_practice/feature/views/home_view.dart';

void main() {
  runApp(
    const ProviderScope(
      child: FutureProviderPracticeApp(),
    ),
  );
}

class FutureProviderPracticeApp extends StatelessWidget {
  const FutureProviderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FutureProvider Practice',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomeView(),
    );
  }
}
