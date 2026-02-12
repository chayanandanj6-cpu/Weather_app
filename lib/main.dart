import 'package:flutter/material.dart';
import 'package:student_details/1stpage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: scree1(),
      theme: ThemeData.dark(useMaterial3: true),
    );
  }
}
