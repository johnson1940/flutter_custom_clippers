import 'dart:math';
import 'package:flutter/material.dart';

/// [BlobClipper] that generates an organic smooth shape.
class BlobClipper extends CustomClipper<Path> {
  final int id; // Use different IDs for different shapes

  BlobClipper({this.id = 1});

  @override
  Path getClip(Size size) {
    Path path = Path();
    final random = Random(id);
    final double centerX = size.width / 2;
    final double centerY = size.height / 2;
    final double radius = min(size.width / 2, size.height / 2);

    final List<Offset> points = [];
    const int numPoints = 8;
    for (int i = 0; i < numPoints; i++) {
      final double angle = (i / numPoints) * 2 * pi;
      final double r = radius * (0.8 + 0.2 * random.nextDouble());
      points.add(Offset(centerX + r * cos(angle), centerY + r * sin(angle)));
    }

    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 0; i < numPoints; i++) {
      final p1 = points[i];
      final p2 = points[(i + 1) % numPoints];
      final controlPoint = Offset((p1.dx + p2.dx) / 2, (p1.dy + p2.dy) / 2);
      
      // We use quadratic bezier to smoothen the blob
      // A more complex implementation would use cubic bezier
      path.quadraticBezierTo(p1.dx, p1.dy, controlPoint.dx, controlPoint.dy);
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    if (oldClipper is BlobClipper) {
      return oldClipper.id != id;
    }
    return true;
  }
}
