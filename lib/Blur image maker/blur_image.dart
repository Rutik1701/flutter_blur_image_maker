import 'dart:ui';
import 'package:flutter/material.dart';

class BlurImage extends StatelessWidget {
  final Widget background;
  final Widget? child;
  final double blur;
  final BorderRadius borderRadius;
  final Color overlayColor;

  const BlurImage({
    super.key,
    required this.background,
    this.child,
    this.blur = 10,
    this.borderRadius = BorderRadius.zero,
    this.overlayColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          background,

          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: blur,
              sigmaY: blur,
            ),
            child: Container(
              color: overlayColor,
            ),
          ),

          if (child != null) child!,
        ],
      ),
    );
  }
}
