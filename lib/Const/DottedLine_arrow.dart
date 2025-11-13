import 'package:flutter/material.dart';

class DottedLineWithArrow extends StatelessWidget {
  final double width; // Width parameter for the dotted line

  const DottedLineWithArrow({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width + 20, 20), // Adjust width for the arrow to fit
      painter: DottedLinePainter(),
    );
  }
}

class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 1.5; // Adjusted stroke width for a finer line

    // Dotted line parameters
    double dotRadius = 1.5; // Increased dot size for visibility
    double spacing = 5.0; // Spacing between dots

    // Draw the starting big dot
    canvas.drawCircle(Offset(0, size.height / 2), dotRadius * 1.5, paint);

    // Draw the dotted line
    for (double x = dotRadius * 2 + spacing;
        x < size.width - 12;
        x += dotRadius * 2 + spacing) {
      canvas.drawCircle(Offset(x, size.height / 2), dotRadius, paint);
    }

    // Draw the ending arrow, adjust to match the exact line position
    _drawArrow(canvas, Offset(size.width - 6, size.height / 2), paint);
  }

  void _drawArrow(Canvas canvas, Offset position, Paint paint) {
    const double arrowSize = 6.0; // Size of the arrow
    final path = Path()
      ..moveTo(position.dx, position.dy) // Start at the arrow's center
      // Draw lines for the arrowhead
      ..lineTo(position.dx - arrowSize, position.dy - arrowSize / 2)
      ..lineTo(position.dx - arrowSize, position.dy + arrowSize / 2);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
