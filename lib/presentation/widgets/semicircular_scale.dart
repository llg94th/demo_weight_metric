import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/scale_range.dart';

class SemicircularScale extends StatelessWidget {
  final ScaleRange scaleRange;
  final double size;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;

  const SemicircularScale({
    super.key,
    required this.scaleRange,
    this.size = 300,
    this.primaryColor = Colors.blue,
    this.secondaryColor = Colors.grey,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: SemicircularScalePainter(
          scaleRange: scaleRange,
          primaryColor: primaryColor,
          secondaryColor: secondaryColor,
          backgroundColor: backgroundColor,
        ),
      ),
    );
  }
}

class SemicircularScalePainter extends CustomPainter {
  final ScaleRange scaleRange;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;

  SemicircularScalePainter({
    required this.scaleRange,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2 - 20;
    
    // Vẽ nền hình bán nguyệt
    _drawSemicircleBackground(canvas, center, radius);
    
    // Vẽ các vạch chia
    _drawScaleMarks(canvas, center, radius);
    
    // Vẽ các số
    _drawScaleNumbers(canvas, center, radius);
    
    // Vẽ kim cố định
    _drawFixedNeedle(canvas, center, radius);
  }

  void _drawSemicircleBackground(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;
    
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, 0, 3.14159, true, paint);
    
    // Vẽ viền
    final borderPaint = Paint()
      ..color = secondaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    canvas.drawArc(rect, 0, 3.14159, false, borderPaint);
  }

  void _drawScaleMarks(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = secondaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    
    final visibleValues = scaleRange.visibleValues;
    
    for (int i = 0; i < visibleValues.length; i++) {
      final value = visibleValues[i];
      final isCurrentValue = (value - scaleRange.currentValue).abs() < 0.01;
      
      // Tính góc cho vạch chia - giá trị hiện tại luôn ở giữa (góc 90 độ)
      final angle = _calculateAngleForValue(value);
      
      // Vẽ vạch chia
      final startRadius = radius - (isCurrentValue ? 30 : 20);
      final endRadius = radius - 10;
      
      final startPoint = Offset(
        center.dx + startRadius * cos(angle),
        center.dy - startRadius * sin(angle),
      );
      final endPoint = Offset(
        center.dx + endRadius * cos(angle),
        center.dy - endRadius * sin(angle),
      );
      
      paint.strokeWidth = isCurrentValue ? 3 : 1;
      paint.color = isCurrentValue ? primaryColor : secondaryColor;
      
      canvas.drawLine(startPoint, endPoint, paint);
    }
  }

  void _drawScaleNumbers(Canvas canvas, Offset center, double radius) {
    final visibleValues = scaleRange.visibleValues;
    
    for (int i = 0; i < visibleValues.length; i++) {
      final value = visibleValues[i];
      final isCurrentValue = (value - scaleRange.currentValue).abs() < 0.01;
      
      // Tính góc cho số - giá trị hiện tại luôn ở giữa (góc 90 độ)
      final angle = _calculateAngleForValue(value);
      
      // Vị trí số
      final textRadius = radius - 50;
      final textOffset = Offset(
        center.dx + textRadius * cos(angle),
        center.dy - textRadius * sin(angle),
      );
      
      // Tạo text style
      final textStyle = TextStyle(
        color: isCurrentValue ? primaryColor : secondaryColor.withOpacity(0.6),
        fontSize: isCurrentValue ? 24 : 16,
        fontWeight: isCurrentValue ? FontWeight.bold : FontWeight.normal,
      );
      
      // Format số: giá trị hiện tại có thể có phần thập phân, các giá trị khác chỉ hiển thị số nguyên
      String displayText;
      if (isCurrentValue) {
        displayText = '${value.toStringAsFixed(1)} kg';
      } else {
        displayText = '${value.round()} kg';
      }
      
      // Vẽ số
      final textSpan = TextSpan(
        text: displayText,
        style: textStyle,
      );
      
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );
      
      textPainter.layout();
      
      // Căn giữa text
      final textPosition = Offset(
        textOffset.dx - textPainter.width / 2,
        textOffset.dy - textPainter.height / 2,
      );
      
      textPainter.paint(canvas, textPosition);
    }
  }

  double _calculateAngleForValue(double value) {
    // Giá trị hiện tại luôn ở giữa (góc 90 độ = π/2)
    final currentValue = scaleRange.currentValue;
    
    // Tính khoảng cách từ giá trị hiện tại
    final difference = value - currentValue;
    
    // Nếu là giá trị hiện tại, trả về góc giữa
    if ((value - currentValue).abs() < 0.01) {
      return pi / 2; // 90 độ
    }
    
    // Các giá trị khác: tính góc dựa trên khoảng cách
    // Mỗi đơn vị tương ứng với 20 độ (π/9 radian)
    final angleOffset = difference * (pi / 9);
    final centerAngle = pi / 2; // 90 độ
    
    return centerAngle + angleOffset;
  }

  void _drawFixedNeedle(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    
    // Vẽ kim cố định (thẳng đứng)
    final needleLength = radius - 60;
    final needleStart = Offset(center.dx, center.dy - radius + 20);
    final needleEnd = Offset(center.dx, center.dy - radius + 20 + needleLength);
    
    canvas.drawLine(needleStart, needleEnd, paint);
    
    // Vẽ đầu kim
    final headPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(needleEnd, 8, headPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
