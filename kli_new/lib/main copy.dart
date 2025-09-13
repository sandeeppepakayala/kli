import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const KliApp());
}

class KliApp extends StatelessWidget {
  const KliApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kli',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}
