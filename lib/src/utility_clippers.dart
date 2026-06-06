import 'package:flutter/material.dart';

/// [HoleClipper] that clips a hole out of the widget.
/// Useful for highlighting parts of the UI.
class HoleClipper extends CustomClipper<Path> {
  final Rect holeRect;
  final bool isCircle;

  HoleClipper({required this.holeRect, this.isCircle = false});

  @override
  Path getClip(Size size) {
    Path path = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    Path holePath = Path();
    if (isCircle) {
      holePath.addOval(holeRect);
    } else {
      holePath.addRect(holeRect);
    }
    
    return Path.combine(PathOperation.difference, path, holePath);
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}

/// [SemicircleClipper] that clips a widget into a semicircle.
class SemicircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.addArc(Rect.fromLTWH(0, 0, size.width, size.height * 2), 0, -3.14159);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

/// [RibbonClipper] that clips a widget into a ribbon/banner shape.
class RibbonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width / 2, size.height * 0.8);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

/// [ArchClipper] that clips a widget with a rounded arch top.
class ArchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.width / 2);
    path.arcToPoint(
      Offset(size.width, size.width / 2),
      radius: Radius.circular(size.width / 2),
    );
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
