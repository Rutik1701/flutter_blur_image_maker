import 'package:flutter/material.dart';
import 'package:flutter_blur_image_maker/Blur%20image%20maker/demo_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: BlurDemoScreen(),
    );
  }
}
