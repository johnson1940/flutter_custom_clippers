import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';

void main() {
  group('Clipper Path Tests', () {
    const size = Size(100.0, 100.0);

    test('ArcClipper returns a path', () {
      final clipper = ArcClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('TriangleClipper returns a path', () {
      final clipper = TriangleClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('ArrowClipper returns a path', () {
      final clipper = ArrowClipper(20, 10, Edge.TOP);
      expect(clipper.getClip(size), isA<Path>());
    });

    test('StarClipper returns a path', () {
      final clipper = StarClipper(5);
      expect(clipper.getClip(size), isA<Path>());
    });

    test('MessageClipper returns a path', () {
      final clipper = MessageClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('MovieTicketClipper returns a path', () {
      final clipper = MovieTicketClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('HexagonalClipper returns a path', () {
      final clipper = HexagonalClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('OctagonalClipper returns a path', () {
      final clipper = OctagonalClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('WaveClipperOne returns a path', () {
      final clipper = WaveClipperOne();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('WaveClipperTwo returns a path', () {
      final clipper = WaveClipperTwo();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('StampClipper returns a path', () {
      final clipper = StampClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('WavyCircleClipper returns a path', () {
      final clipper = WavyCircleClipper(10);
      expect(clipper.getClip(size), isA<Path>());
    });

    test('PolygonClipper returns a path', () {
      final clipper = PolygonClipper(5);
      expect(clipper.getClip(size), isA<Path>());
    });

    test('TrapezoidClipper returns a path', () {
      final clipper = TrapezoidClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('SkewClipper returns a path', () {
      final clipper = SkewClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('TicketNotchClipper returns a path', () {
      final clipper = TicketNotchClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('StepClipper returns a path', () {
      final clipper = StepClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('DirectionalMessageClipper returns a path', () {
      final clipper = DirectionalMessageClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('ConcaveCornerClipper returns a path', () {
      final clipper = ConcaveCornerClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('SelectiveBevelClipper returns a path', () {
      final clipper = SelectiveBevelClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('BlobClipper returns a path', () {
      final clipper = BlobClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('HeartClipper returns a path', () {
      final clipper = HeartClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('CrossClipper returns a path', () {
      final clipper = CrossClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('MoonClipper returns a path', () {
      final clipper = MoonClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('CloverClipper returns a path', () {
      final clipper = CloverClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('HoleClipper returns a path', () {
      final clipper = HoleClipper(holeRect: const Rect.fromLTWH(10, 10, 50, 50));
      expect(clipper.getClip(size), isA<Path>());
    });

    test('SemicircleClipper returns a path', () {
      final clipper = SemicircleClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('RibbonClipper returns a path', () {
      final clipper = RibbonClipper();
      expect(clipper.getClip(size), isA<Path>());
    });

    test('ArchClipper returns a path', () {
      final clipper = ArchClipper();
      expect(clipper.getClip(size), isA<Path>());
    });
  });

  group('Clipper Reclip Tests', () {
    test('ArcClipper shouldReclip returns true if instance changed', () {
      final clipper = ArcClipper();
      expect(clipper.shouldReclip(ArcClipper()), isTrue);
    });

    test('MultipleRoundedCurveClipper shouldReclip returns false', () {
      final clipper = MultipleRoundedCurveClipper();
      expect(clipper.shouldReclip(MultipleRoundedCurveClipper()), isFalse);
    });

    test('ArrowClipper shouldReclip checks values', () {
      final clipper1 = ArrowClipper(10, 5, Edge.TOP);
      final clipper2 = ArrowClipper(10, 5, Edge.TOP);
      final clipper3 = ArrowClipper(15, 5, Edge.TOP);

      expect(clipper1.shouldReclip(clipper2), isFalse);
      expect(clipper1.shouldReclip(clipper3), isTrue);
    });

    test('PolygonClipper shouldReclip checks values', () {
      final clipper1 = PolygonClipper(5);
      final clipper2 = PolygonClipper(5);
      final clipper3 = PolygonClipper(6);

      expect(clipper1.shouldReclip(clipper2), isFalse);
      expect(clipper1.shouldReclip(clipper3), isTrue);
    });
  });
}
