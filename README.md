# 🌫️ Blur Image Maker (Flutter)

A lightweight, reusable Flutter widget to create **blurred images and frosted glass UI effects** using native GPU-accelerated blur.

Perfect for:
- Glassmorphism UI
- Login screens
- Media players
- Dialogs & bottom sheets
- Modern premium designs

---

## ✨ Features

- 🌫️ Background blur using `BackdropFilter`
- 🧊 Frosted glass effect
- 🎛️ Adjustable blur intensity
- 🎨 Custom overlay color
- 🔲 Rounded corner support
- ♻️ Fully reusable widget
- 🚀 No third-party dependencies

---

## 📸 Preview



https://github.com/user-attachments/assets/c6f3c214-2f74-484e-90bf-a6331f59b66a


---

## ✨ Installation
Add this to your package's pubspec.yaml file:
```
dependencies:
  blur_image_maker:
    path: ../blur_image_maker
```
from git:
```
dependencies:
  blur_image_maker:
    git:
      url: https://github.com/yourusername/blur_image_maker.git
```
Then Run:
```
flutter pub get
```
## 📁 Folder Structure
```
blur_image_maker/
│
├── lib/
│   ├── blur_image.dart
│   └── blur_image_maker.dart
│
├── example/
│   └── blur_demo_screen.dart
│
└── README.md

  ```
## 🚀 Usage
1️⃣ Import
```
import 'package:blur_image_maker/blur_image.dart';
```
2️⃣ Basic Blur Image

Use BlurImage to blur any background widget (image, video, gradient, etc.).
```
BlurImage(
  blur: 10,
  background: Image.network(
    "https://picsum.photos/600/900",
    fit: BoxFit.cover,
  ),
)
```
3️⃣ Frosted Glass Effect (Recommended)
```
BlurImage(
  blur: 15,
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
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ),
  ),
)
```
4️⃣ Full Demo Screen Example

A complete demo with live blur control using Slider.
```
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
                child: const Center(
                  child: Text(
                    "Frosted Glass Effect",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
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
    );
  }
}
```
## 📜 License
MIT License
```
Copyright (c) 2025 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy  
of this software and associated documentation files (the "Software"), to deal  
in the Software without restriction, including without limitation the rights  
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell  
copies of the Software, and to permit persons to whom the Software is  
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all  
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED **"AS IS"**, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,  
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```
