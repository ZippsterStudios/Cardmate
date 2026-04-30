import 'package:flutter/material.dart';

class PawnIcon extends StatelessWidget {
  final Color fill;
  final Color stroke;

  const PawnIcon({
    super.key,
    required this.fill,
    required this.stroke,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _PawnPainter(fill: fill, stroke: stroke));
  }
}

class _PawnPainter extends CustomPainter {
  final Color fill;
  final Color stroke;

  const _PawnPainter({required this.fill, required this.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide;
    final origin = Offset((size.width - scale) / 2, (size.height - scale) / 2);
    canvas.save();
    canvas.translate(origin.dx, origin.dy);

    final path = _pawnPath(scale);
    final shadow = Paint()
      ..color = const Color(0x99000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    canvas.drawPath(path.shift(const Offset(0, 3)), shadow);
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(path, _strokePaint(scale));
    canvas.restore();
  }

  Paint _strokePaint(double scale) {
    return Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = scale * 0.075
      ..strokeJoin = StrokeJoin.round;
  }

  Path _pawnPath(double s) {
    return Path()
      ..addOval(_head(s))
      ..addRRect(_rounded(s, 0.33, 0.34, 0.34, 0.28, 0.08))
      ..addRRect(_rounded(s, 0.24, 0.58, 0.52, 0.16, 0.06))
      ..addRRect(_rounded(s, 0.16, 0.72, 0.68, 0.13, 0.05));
  }

  Rect _head(double s) {
    return Rect.fromCircle(
      center: Offset(s * 0.5, s * 0.22),
      radius: s * 0.15,
    );
  }

  RRect _rounded(
    double s,
    double left,
    double top,
    double width,
    double height,
    double radius,
  ) {
    return RRect.fromRectAndRadius(
      Rect.fromLTWH(s * left, s * top, s * width, s * height),
      Radius.circular(s * radius),
    );
  }

  @override
  bool shouldRepaint(covariant _PawnPainter oldDelegate) {
    return oldDelegate.fill != fill || oldDelegate.stroke != stroke;
  }
}
