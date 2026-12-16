import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const ResepDuniaApp());
}

class ResepDuniaApp extends StatelessWidget {
  const ResepDuniaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resep Dunia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
