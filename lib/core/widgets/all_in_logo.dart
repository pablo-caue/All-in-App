import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class AllInLogo extends StatelessWidget {
  const AllInLogo({
    super.key,
    this.size = 44,
    this.showName = true,
    this.compact = false,
    this.color = AppColors.white,
    this.alignment = MainAxisAlignment.start,
  });

  final double size;
  final bool showName;
  final bool compact;
  final Color color;
  final MainAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: Size.square(size),
          painter: _LogoMarkPainter(color),
        ),
        if (showName) ...[
          SizedBox(width: compact ? 8 : 12),
          Text(
            'ALL IN',
            style: AppTextStyles.headingLarge.copyWith(
              color: color,
              fontSize: compact ? 20 : 28,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ],
    );
  }
}

class _LogoMarkPainter extends CustomPainter {
  const _LogoMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.12;
    final paint = Paint()
      ..color = color
      ..strokeWidth = stroke
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final rect = Offset.zero & size;
    canvas.drawArc(rect.deflate(stroke), 0.55, 4.85, false, paint);
    canvas.drawLine(
      Offset(size.width * 0.56, size.height * 0.5),
      Offset(size.width * 0.92, size.height * 0.5),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _LogoMarkPainter oldDelegate) => oldDelegate.color != color;
}
