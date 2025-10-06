import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class GlobalBackground extends StatelessWidget {
  final Widget child;

  const GlobalBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        IgnorePointer(
          child: CustomPaint(
            painter: _SubtlePatternPainter(
              dotColor: AppColors.textTertiary.withOpacity(0.08),
              accentColor: AppColors.primary.withOpacity(0.06),
            ),
            size: Size.infinite,
          ),
        ),
      ],
    );
  }
}

class _SubtlePatternPainter extends CustomPainter {
  final Color dotColor;
  final Color accentColor;

  _SubtlePatternPainter({required this.dotColor, required this.accentColor});

  @override
  void paint(Canvas canvas, Size size) {
    _drawDotGrid(canvas, size);
    _drawCornerShapes(canvas, size);
  }

  void _drawDotGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dotColor
      ..style = PaintingStyle.fill;

    const double spacing = 24;
    const double radius = 1.2;

    for (double y = spacing / 2; y < size.height; y += spacing) {
      for (double x = spacing / 2; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  void _drawCornerShapes(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Top-left concentric arcs
    const int arcCount = 3;
    for (int i = 0; i < arcCount; i++) {
      final rect = Rect.fromLTWH(-20 - i * 18, -20 - i * 18, 120 + i * 36, 120 + i * 36);
      canvas.drawArc(rect, 0.6, 1.2, false, paint);
    }

    // Bottom-right rounded rectangles
    final rectPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final baseRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width + 40, size.height + 40),
        width: 220,
        height: 220,
      ),
      const Radius.circular(24),
    );

    for (int i = 0; i < 3; i++) {
      final inset = i * 16.0;
      canvas.drawRRect(baseRect.deflate(inset), rectPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


