import 'package:flutter/material.dart';

/// [TicketNotchClipper] that adds semi-circular notches at specific positions.
class TicketNotchClipper extends CustomClipper<Path> {
  final double position; // 0.0 to 1.0
  final double borderRadius;
  final double notchRadius;

  TicketNotchClipper({
    this.position = 0.75,
    this.borderRadius = 0.0,
    this.notchRadius = 10.0,
  });

  @override
  Path getClip(Size size) {
    Path path = Path();
    double notchCenterY = size.height * position;

    path.moveTo(borderRadius, 0);
    path.lineTo(size.width - borderRadius, 0);
    if (borderRadius > 0) {
      path.arcToPoint(Offset(size.width, borderRadius), radius: Radius.circular(borderRadius));
    }
    
    // Right side notch
    path.lineTo(size.width, notchCenterY - notchRadius);
    path.arcToPoint(
      Offset(size.width, notchCenterY + notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );
    
    path.lineTo(size.width, size.height - borderRadius);
    if (borderRadius > 0) {
      path.arcToPoint(Offset(size.width - borderRadius, size.height), radius: Radius.circular(borderRadius));
    }
    
    path.lineTo(borderRadius, size.height);
    if (borderRadius > 0) {
      path.arcToPoint(Offset(0, size.height - borderRadius), radius: Radius.circular(borderRadius));
    }

    // Left side notch
    path.lineTo(0, notchCenterY + notchRadius);
    path.arcToPoint(
      Offset(0, notchCenterY - notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    path.lineTo(0, borderRadius);
    if (borderRadius > 0) {
      path.arcToPoint(Offset(borderRadius, 0), radius: Radius.circular(borderRadius));
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}

/// [StepClipper] that creates a staircase effect on the bottom edge.
class StepClipper extends CustomClipper<Path> {
  final int steps;

  StepClipper({this.steps = 5});

  @override
  Path getClip(Size size) {
    Path path = Path();
    double stepWidth = size.width / steps;
    double stepHeight = size.height / (steps + 1);

    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, stepHeight);

    for (int i = 1; i < steps; i++) {
      path.lineTo(size.width - (stepWidth * i), stepHeight * i);
      path.lineTo(size.width - (stepWidth * i), stepHeight * (i + 1));
    }

    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
