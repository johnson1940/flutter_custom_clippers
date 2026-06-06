import 'package:flutter/material.dart';

/// [ConcaveCornerClipper] that creates inward curving corners.
class ConcaveCornerClipper extends CustomClipper<Path> {
  final double radius;

  ConcaveCornerClipper({this.radius = 20.0});

  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(radius, 0);
    path.lineTo(size.width - radius, 0);
    path.arcToPoint(Offset(size.width, radius), radius: Radius.circular(radius), clockwise: false);
    path.lineTo(size.width, size.height - radius);
    path.arcToPoint(Offset(size.width - radius, size.height), radius: Radius.circular(radius), clockwise: false);
    path.lineTo(radius, size.height);
    path.arcToPoint(Offset(0, size.height - radius), radius: Radius.circular(radius), clockwise: false);
    path.lineTo(0, radius);
    path.arcToPoint(Offset(radius, 0), radius: Radius.circular(radius), clockwise: false);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}

/// [SelectiveBevelClipper] that bevels specific corners.
class SelectiveBevelClipper extends CustomClipper<Path> {
  final double bevel;
  final bool topLeft;
  final bool topRight;
  final bool bottomLeft;
  final bool bottomRight;

  SelectiveBevelClipper({
    this.bevel = 20.0,
    this.topLeft = true,
    this.topRight = false,
    this.bottomLeft = false,
    this.bottomRight = true,
  });

  @override
  Path getClip(Size size) {
    Path path = Path();
    
    // Top Left
    if (topLeft) {
      path.moveTo(0, bevel);
      path.lineTo(bevel, 0);
    } else {
      path.moveTo(0, 0);
    }

    // Top Right
    if (topRight) {
      path.lineTo(size.width - bevel, 0);
      path.lineTo(size.width, bevel);
    } else {
      path.lineTo(size.width, 0);
    }

    // Bottom Right
    if (bottomRight) {
      path.lineTo(size.width, size.height - bevel);
      path.lineTo(size.width - bevel, size.height);
    } else {
      path.lineTo(size.width, size.height);
    }

    // Bottom Left
    if (bottomLeft) {
      path.lineTo(bevel, size.height);
      path.lineTo(0, size.height - bevel);
    } else {
      path.lineTo(0, size.height);
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
