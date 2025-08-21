import 'package:flutter/material.dart';
import 'presentation/pages/weight_scale_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thước Đo Trọng Lượng',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const WeightScalePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
