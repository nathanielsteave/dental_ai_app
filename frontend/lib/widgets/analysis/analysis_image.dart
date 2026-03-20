import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:ui' as ui;

class AnalysisImage extends StatelessWidget {
  final String imagePath;
  final List<Map<String, dynamic>> detections;

  const AnalysisImage({
    Key? key,
    required this.imagePath,
    required this.detections,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.file(
            File(imagePath),
            height: 300,
            fit: BoxFit.cover,
          ),
        ),
        CustomPaint(
          size: Size(400, 300),
          painter: DetectionOverlayPainter(detections),
        ),
      ],
    );
  }
}

class DetectionOverlayPainter extends CustomPainter {
  final List<Map<String, dynamic>> detections;

  DetectionOverlayPainter(this.detections);

  @override
  void paint(Canvas canvas, Size size) {
    for (var detection in detections) {
      final bbox = detection['bbox'] as List<double>;
      final confidence = detection['confidence'] as double;
      final color = Color(detection['color']);

      // Bounding box
      final rect = Rect.fromLTWH(
        size.width * bbox[0],
        size.height * bbox[1],
        size.width * (bbox[2] - bbox[0]),
        size.height * (bbox[3] - bbox[1]),
      );

      final paint = Paint()
        ..color = color.withOpacity(0.3)
        ..style = PaintingStyle.fill;

      final strokePaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;

      canvas.drawRect(rect, paint);
      canvas.drawRect(rect, strokePaint);

      // Confidence label
      final textPainter = TextPainter(
        text: TextSpan(
          text: '${detection['label']}: ${(confidence * 100).toInt()}%',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(color: Colors.black, offset: Offset(1, 1), blurRadius: 2),
            ],
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      canvas.drawRect(
        Rect.fromLTWH(rect.left, rect.top - 25, textPainter.width + 12, 25),
        Paint()..color = color.withOpacity(0.8),
      );
      textPainter.paint(canvas, Offset(rect.left + 6, rect.top - 22));
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}