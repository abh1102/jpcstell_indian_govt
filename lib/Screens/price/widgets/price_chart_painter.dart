import 'package:flutter/material.dart';

class PriceChartPainter extends CustomPainter {
  final List<double> data;

  PriceChartPainter({
    required this.data,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = const Color(0xFFE9EEF5)
      ..strokeWidth = 0.7;

    final linePaint = Paint()
      ..color = const Color(0xFF145BDD)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final pointPaint = Paint()
      ..color = const Color(0xFF145BDD)
      ..style = PaintingStyle.fill;

    const leftPadding = 38.0;
    const rightPadding = 5.0;
    const topPadding = 10.0;
    const bottomPadding = 25.0;

    final chartWidth = size.width - leftPadding - rightPadding;
    final chartHeight = size.height - topPadding - bottomPadding;

    // ------------------------------------------------------------
    // VALUES
    // ------------------------------------------------------------

    double minValue = data.reduce((a, b) => a < b ? a : b);
    double maxValue = data.reduce((a, b) => a > b ? a : b);

    final range = maxValue - minValue;

    minValue -= range * 0.25;
    maxValue += range * 0.25;

    // ------------------------------------------------------------
    // GRID
    // ------------------------------------------------------------

    const gridCount = 4;

    for (int i = 0; i <= gridCount; i++) {
      final y = topPadding + (chartHeight / gridCount) * i;

      canvas.drawLine(
        Offset(leftPadding, y),
        Offset(size.width - rightPadding, y),
        paint,
      );

      final value = maxValue - ((maxValue - minValue) / gridCount) * i;

      final textPainter = TextPainter(
        text: TextSpan(
          text: '${(value / 1000).round()}K',
          style: const TextStyle(
            fontSize: 9,
            color: Color(0xFF8C949E),
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      textPainter.paint(
        canvas,
        Offset(0, y - textPainter.height / 2),
      );
    }

    // ------------------------------------------------------------
    // X AXIS
    // ------------------------------------------------------------

    final dates = [
      '10 May',
      '17 May',
      '24 May',
      '31 May',
      '10 Jun',
    ];

    for (int i = 0; i < dates.length; i++) {
      final x = leftPadding + (chartWidth / (dates.length - 1)) * i;

      final textPainter = TextPainter(
        text: TextSpan(
          text: dates[i],
          style: const TextStyle(
            fontSize: 8.5,
            color: Color(0xFF8C949E),
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      textPainter.paint(
        canvas,
        Offset(
          x - textPainter.width / 2,
          size.height - 17,
        ),
      );
    }

    // ------------------------------------------------------------
    // CHART PATH
    // ------------------------------------------------------------

    final path = Path();
    final points = <Offset>[];

    for (int i = 0; i < data.length; i++) {
      final x = leftPadding + (chartWidth / (data.length - 1)) * i;

      final normalized = (data[i] - minValue) / (maxValue - minValue);

      final y = topPadding + chartHeight - normalized * chartHeight;

      final point = Offset(x, y);
      points.add(point);

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    // ------------------------------------------------------------
    // DRAW LINE
    // ------------------------------------------------------------

    canvas.drawPath(path, linePaint);

    // ------------------------------------------------------------
    // DRAW POINTS
    // ------------------------------------------------------------

    for (final point in points) {
      canvas.drawCircle(point, 2.2, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant PriceChartPainter oldDelegate) {
    return oldDelegate.data != data;
  }
}
