import 'package:flutter/material.dart';
import '/core/theme/app_theme.dart';

class CameraOverlay extends StatelessWidget {
  const CameraOverlay({super.key});
  
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: TeethOverlayPainter(),
    );
  }
}

class TeethOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final ovalWidth = size.width * 0.7;
    final ovalHeight = size.height * 0.4;

    // Main teeth oval
    canvas.drawOval(
      Rect.fromLTWH(
        centerX - ovalWidth / 2,
        centerY - ovalHeight / 2,
        ovalWidth,
        ovalHeight,
      ),
      paint,
    );

    // Corner guides
    final guidePaint = Paint()
      ..color = AppTheme.primaryColor.withValues(alpha: 0.8)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    // Top-left corner
    canvas.drawLine(
      Offset(centerX - ovalWidth/2 + 20, centerY - ovalHeight/2 + 20),
      Offset(centerX - ovalWidth/2 + 50, centerY - ovalHeight/2 + 50),
      guidePaint,
    );

    // Top-right corner
    canvas.drawLine(
      Offset(centerX + ovalWidth/2 - 50, centerY - ovalHeight/2 + 20),
      Offset(centerX + ovalWidth/2 - 20, centerY - ovalHeight/2 + 50),
      guidePaint,
    );

    // Instructions text
    final textPainter = TextPainter(
      text: const TextSpan(
        text: 'CENTER TEETH',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(color: Colors.black54, offset: Offset(1, 1), blurRadius: 3),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(centerX - textPainter.width / 2, centerY + ovalHeight / 2 + 20),
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}