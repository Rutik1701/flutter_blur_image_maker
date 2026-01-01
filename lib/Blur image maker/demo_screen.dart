import 'package:flutter/material.dart';
import 'blur_image.dart';

class BlurDemoScreen extends StatefulWidget {
  const BlurDemoScreen({super.key});

  @override
  State<BlurDemoScreen> createState() => _BlurDemoScreenState();
}

class _BlurDemoScreenState extends State<BlurDemoScreen> {
  double blurValue = 8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Blur Image Maker Demo"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: BlurImage(
                blur: blurValue,
                borderRadius: BorderRadius.circular(24),
                overlayColor: Colors.black.withOpacity(0.25),
                background: Image.network(
                  "https://picsum.photos/600/900",
                  fit: BoxFit.cover,
                ),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      "Frosted Glass Effect",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 🎚️ Blur Controller
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "Blur Intensity: ${blurValue.toInt()}",
                  style: const TextStyle(fontSize: 16),
                ),
                Slider(
                  value: blurValue,
                  min: 0,
                  max: 25,
                  divisions: 25,
                  onChanged: (value) {
                    setState(() => blurValue = value);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
