import 'package:flutter/material.dart';

import 'screens/home_page.dart';

void main() {
  runApp(const DailyInfoApp());
}

class DailyInfoApp extends StatelessWidget {
  const DailyInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
