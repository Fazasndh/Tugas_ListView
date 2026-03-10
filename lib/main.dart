import 'package:flutter/material.dart';
import 'home_page.dart'; 

void main() => runApp(const KamSewaApp());

class KamSewaApp extends StatelessWidget {
  const KamSewaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kamera Sewa Jogja',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomePage(),
    );
  }
}