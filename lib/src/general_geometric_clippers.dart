import 'dart:math';
import 'package:flutter/material.dart';

/// [PolygonClipper] that can be used with [ClipPath] to clip widget in any regular polygon shape.
/// You can specify the number of [sides].
class PolygonClipper extends CustomClipper<Path> {
  final int sides;
  final double rotate;

  PolygonClipper(this.sides, {this.rotate = 0.0}) : assert(sides >= 3);

  @override
  Path getClip(Size size) {
    Path path = Path();
    double angle = (pi * 2) / sides;
    double radius = min(size.width / 2, size.height / 2);
    Offset center = Offset(size.width / 2, size.height / 2);

    Offset startPoint = Offset(
      radius * cos(rotate) + center.dx,
      radius * sin(rotate) + center.dy,
    );

    path.moveTo(startPoint.dx, startPoint.dy);

    for (int i = 1; i <= sides; i++) {
      double x = radius * cos(rotate + angle * i) + center.dx;
      double y = radius * sin(rotate + angle * i) + center.dy;
      path.lineTo(x, y);
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    if (oldClipper is PolygonClipper) {
      return oldClipper.sides != sides || oldClipper.rotate != rotate;
    }
    return true;
  }
}

/// [TrapezoidClipper] that can be used with [ClipPath] to clip widget in a trapezoid shape.
class TrapezoidClipper extends CustomClipper<Path> {
  final double cutLength;
  final bool edgeAtTop;

  TrapezoidClipper({this.cutLength = 20.0, this.edgeAtTop = true});

  @override
  Path getClip(Size size) {
    Path path = Path();
    if (edgeAtTop) {
      path.moveTo(cutLength, 0);
      path.lineTo(size.width - cutLength, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
    } else {
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width - cutLength, size.height);
      path.lineTo(cutLength, size.height);
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    if (oldClipper is TrapezoidClipper) {
      return oldClipper.cutLength != cutLength || oldClipper.edgeAtTop != edgeAtTop;
    }
    return true;
  }
}

/// [SkewClipper] that can be used with [ClipPath] to skew a widget.
class SkewClipper extends CustomClipper<Path> {
  final double skewAmount;
  final bool skewRight;

  SkewClipper({this.skewAmount = 20.0, this.skewRight = true});

  @override
  Path getClip(Size size) {
    Path path = Path();
    if (skewRight) {
      path.moveTo(skewAmount, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width - skewAmount, size.height);
      path.lineTo(0, size.height);
    } else {
      path.moveTo(0, 0);
      path.lineTo(size.width - skewAmount, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(skewAmount, size.height);
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    if (oldClipper is SkewClipper) {
      return oldClipper.skewAmount != skewAmount || oldClipper.skewRight != skewRight;
    }
    return true;
  }
}
