import 'package:flutter/material.dart';

/// [StampClipper] that can be used with [ClipPath] to clip widget in Stamp shape.
/// It creates semi-circular cutouts on all four sides.
class StampClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    const double radius = 10.0;
    const double diameter = radius * 2;

    // Top edge
    double x = radius;
    path.moveTo(0, radius);
    while (x < size.width - radius) {
      path.relativeArcToPoint(
        const Offset(diameter, 0),
        radius: const Radius.circular(radius),
      );
      x += diameter + radius;
    }
    path.lineTo(size.width, 0);

    // Right edge
    double y = radius;
    path.lineTo(size.width, radius);
    while (y < size.height - radius) {
      path.relativeArcToPoint(
        const Offset(0, diameter),
        radius: const Radius.circular(radius),
      );
      y += diameter + radius;
    }
    path.lineTo(size.width, size.height);

    // Bottom edge
    x = size.width - radius;
    path.lineTo(x, size.height);
    while (x > radius) {
      path.relativeArcToPoint(
        const Offset(-diameter, 0),
        radius: const Radius.circular(radius),
      );
      x -= (diameter + radius);
    }
    path.lineTo(0, size.height);

    // Left edge
    y = size.height - radius;
    path.lineTo(0, y);
    while (y > radius) {
      path.relativeArcToPoint(
        const Offset(0, -diameter),
        radius: const Radius.circular(radius),
      );
      y -= (diameter + radius);
    }
    path.lineTo(0, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
