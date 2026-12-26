import 'package:flutter/material.dart';

class MasroofyApp extends StatelessWidget {
  const MasroofyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Masroofy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Masroofy'),
        ),
      ),
    );
  }
}
