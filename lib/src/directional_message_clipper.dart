import 'package:flutter/material.dart';

/// [DirectionalMessageClipper] with configurable tail position.
class DirectionalMessageClipper extends CustomClipper<Path> {
  final double borderRadius;
  final double tailWidth;
  final double tailHeight;
  final double tailPosition; // 0.0 to 1.0
  final MessageEdge edge;

  DirectionalMessageClipper({
    this.borderRadius = 8.0,
    this.tailWidth = 15.0,
    this.tailHeight = 10.0,
    this.tailPosition = 0.5,
    this.edge = MessageEdge.bottom,
  });

  @override
  Path getClip(Size size) {
    Path path = Path();
    RRect rect;

    switch (edge) {
      case MessageEdge.top:
        rect = RRect.fromLTRBR(0, tailHeight, size.width, size.height, Radius.circular(borderRadius));
        path.addRRect(rect);
        double x = size.width * tailPosition;
        path.moveTo(x - tailWidth / 2, tailHeight);
        path.lineTo(x, 0);
        path.lineTo(x + tailWidth / 2, tailHeight);
        break;
      case MessageEdge.bottom:
        rect = RRect.fromLTRBR(0, 0, size.width, size.height - tailHeight, Radius.circular(borderRadius));
        path.addRRect(rect);
        double x = size.width * tailPosition;
        path.moveTo(x - tailWidth / 2, size.height - tailHeight);
        path.lineTo(x, size.height);
        path.lineTo(x + tailWidth / 2, size.height - tailHeight);
        break;
      case MessageEdge.left:
        rect = RRect.fromLTRBR(tailHeight, 0, size.width, size.height, Radius.circular(borderRadius));
        path.addRRect(rect);
        double y = size.height * tailPosition;
        path.moveTo(tailHeight, y - tailWidth / 2);
        path.lineTo(0, y);
        path.lineTo(tailHeight, y + tailWidth / 2);
        break;
      case MessageEdge.right:
        rect = RRect.fromLTRBR(0, 0, size.width - tailHeight, size.height, Radius.circular(borderRadius));
        path.addRRect(rect);
        double y = size.height * tailPosition;
        path.moveTo(size.width - tailHeight, y - tailWidth / 2);
        path.lineTo(size.width, y);
        path.lineTo(size.width - tailHeight, y + tailWidth / 2);
        break;
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}

enum MessageEdge { top, bottom, left, right }
