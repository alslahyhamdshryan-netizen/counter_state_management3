import 'package:flutter/material.dart';

class AppClippers {
  AppClippers._();
}

class WaveClipper extends CustomClipper<Path> {
  const WaveClipper({this.waveHeight = 46});

  final double waveHeight;

  @override
  Path getClip(Size size) {
    final path = Path()..lineTo(0, size.height - waveHeight);
    path.quadraticBezierTo(size.width * .25, size.height - 4, size.width * .52, size.height - waveHeight);
    path.quadraticBezierTo(size.width * .78, size.height - waveHeight - 25, size.width, size.height - 10);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant WaveClipper oldClipper) => oldClipper.waveHeight != waveHeight;
}
