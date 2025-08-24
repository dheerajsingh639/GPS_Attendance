import 'package:biometrics/global/colors.dart';
import 'package:flutter/material.dart';

class CornerPainter extends CustomPainter {
  final bool top;
  final bool bottom;
  final bool left;
  final bool right;

  CornerPainter({this.top = false, this.bottom = false, this.left = false, this.right = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = appColors.primaryColor
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    if (top && left) {
      canvas.drawLine(Offset(0, size.height), Offset(0, 0), paint);
      canvas.drawLine(Offset(0, 0), Offset(size.width, 0), paint);
    }

    if (top && right) {
      canvas.drawLine(Offset(size.width, size.height), Offset(size.width, 0), paint);
      canvas.drawLine(Offset(size.width, 0), Offset(0, 0), paint);
    }

    if (bottom && left) {
      canvas.drawLine(Offset(0, 0), Offset(0, size.height), paint);
      canvas.drawLine(Offset(0, size.height), Offset(size.width, size.height), paint);
    }

    if (bottom && right) {
      canvas.drawLine(Offset(size.width, 0), Offset(size.width, size.height), paint);
      canvas.drawLine(Offset(size.width, size.height), Offset(0, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
