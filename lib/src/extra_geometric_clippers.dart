import 'dart:math';
import 'package:flutter/material.dart';

/// [HeartClipper] that clips a widget in a heart shape.
class HeartClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double width = size.width;
    double height = size.height;

    path.moveTo(0.5 * width, height * 0.35);
    path.cubicTo(0.2 * width, height * 0.1, -0.25 * width, height * 0.6,
        0.5 * width, height);
    path.moveTo(0.5 * width, height * 0.35);
    path.cubicTo(0.8 * width, height * 0.1, 1.25 * width, height * 0.6,
        0.5 * width, height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

/// [CrossClipper] that clips a widget in a cross/plus shape.
class CrossClipper extends CustomClipper<Path> {
  final double thickness;

  CrossClipper({this.thickness = 20.0});

  @override
  Path getClip(Size size) {
    Path path = Path();
    double midX = size.width / 2;
    double midY = size.height / 2;
    double t = thickness / 2;

    path.moveTo(midX - t, 0);
    path.lineTo(midX + t, 0);
    path.lineTo(midX + t, midY - t);
    path.lineTo(size.width, midY - t);
    path.lineTo(size.width, midY + t);
    path.lineTo(midX + t, midY + t);
    path.lineTo(midX + t, size.height);
    path.lineTo(midX - t, size.height);
    path.lineTo(midX - t, midY + t);
    path.lineTo(0, midY + t);
    path.lineTo(0, midY - t);
    path.lineTo(midX - t, midY - t);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}

/// [MoonClipper] that clips a widget in a crescent moon shape.
class MoonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path.combine(
      PathOperation.difference,
      Path()
        ..addOval(Rect.fromLTRB(0, 0, size.width, size.height)),
      Path()
        ..addOval(Rect.fromLTRB(
            size.width * 0.2, 0, size.width * 1.2, size.height * 0.8)),
    );
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

/// [CloverClipper] that clips a widget in a four-leaf clover shape.
class CloverClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double w = size.width;
    double h = size.height;
    
    path.addOval(Rect.fromLTWH(w * 0.25, 0, w * 0.5, h * 0.5));
    path.addOval(Rect.fromLTWH(w * 0.25, h * 0.5, w * 0.5, h * 0.5));
    path.addOval(Rect.fromLTWH(0, h * 0.25, w * 0.5, h * 0.5));
    path.addOval(Rect.fromLTWH(w * 0.5, h * 0.25, w * 0.5, h * 0.5));
    
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
