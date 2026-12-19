import 'package:flutter/material.dart';
import 'package:homme_nouveau/core/theme.dart';

class HommeNouveauLogo extends StatelessWidget {
  final double size;
  final bool withText;

  const HommeNouveauLogo({
    super.key,
    this.size = 120,
    this.withText = false,
  });

  @override
  Widget build(BuildContext context) {
    if (withText) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Symbol(size: size * 0.5),
          const SizedBox(width: 8),
          Text(
            "L'Homme Nouveau",
            style: TextStyle(
              fontSize: size * 0.32,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
              letterSpacing: -0.5,
            ),
          ),
        ],
      );
    }
    return _Symbol(size: size);
  }
}

class _Symbol extends StatelessWidget {
  final double size;

  const _Symbol({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.85,
      child: CustomPaint(
        painter: _LogoPainter(color: AppColors.primary),
        size: Size(size, size * 0.85),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  final Color color;

  _LogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // H
    final hX = size.width * 0.12;
    final letterHeight = size.height * 0.45;
    final letterTop = size.height * 0.25;
    canvas.drawLine(
      Offset(hX, letterTop),
      Offset(hX, letterTop + letterHeight),
      paint,
    );
    canvas.drawLine(
      Offset(hX + size.width * 0.18, letterTop),
      Offset(hX + size.width * 0.18, letterTop + letterHeight),
      paint,
    );
    canvas.drawLine(
      Offset(hX, letterTop + letterHeight * 0.5),
      Offset(hX + size.width * 0.18, letterTop + letterHeight * 0.5),
      paint,
    );

    // N
    final nX = size.width * 0.36;
    canvas.drawLine(
      Offset(nX, letterTop + letterHeight),
      Offset(nX, letterTop),
      paint,
    );
    canvas.drawLine(
      Offset(nX, letterTop),
      Offset(nX + size.width * 0.22, letterTop + letterHeight),
      paint,
    );
    canvas.drawLine(
      Offset(nX + size.width * 0.22, letterTop),
      Offset(nX + size.width * 0.22, letterTop + letterHeight),
      paint,
    );

    // Heart / Anchor shape
    final heartPath = Path();
    final heartCenter = Offset(size.width * 0.72, size.height * 0.55);
    final heartSize = size.width * 0.35;

    heartPath.moveTo(heartCenter.dx, heartCenter.dy + heartSize * 0.45);
    heartPath.cubicTo(
      heartCenter.dx - heartSize * 0.55,
      heartCenter.dy - heartSize * 0.25,
      heartCenter.dx - heartSize * 0.55,
      heartCenter.dy - heartSize * 0.75,
      heartCenter.dx - heartSize * 0.15,
      heartCenter.dy - heartSize * 0.75,
    );
    heartPath.cubicTo(
      heartCenter.dx + heartSize * 0.05,
      heartCenter.dy - heartSize * 0.75,
      heartCenter.dx,
      heartCenter.dy - heartSize * 0.55,
      heartCenter.dx,
      heartCenter.dy - heartSize * 0.55,
    );
    heartPath.cubicTo(
      heartCenter.dx,
      heartCenter.dy - heartSize * 0.55,
      heartCenter.dx + heartSize * 0.05,
      heartCenter.dy - heartSize * 0.75,
      heartCenter.dx + heartSize * 0.45,
      heartCenter.dy - heartSize * 0.75,
    );
    heartPath.cubicTo(
      heartCenter.dx + heartSize * 0.85,
      heartCenter.dy - heartSize * 0.75,
      heartCenter.dx + heartSize * 0.55,
      heartCenter.dy - heartSize * 0.25,
      heartCenter.dx,
      heartCenter.dy + heartSize * 0.45,
    );
    heartPath.close();

    canvas.drawPath(heartPath, fillPaint);

    // Cross on top of heart
    final crossCenter = Offset(size.width * 0.72, size.height * 0.18);
    final crossLen = size.width * 0.16;
    canvas.drawLine(
      Offset(crossCenter.dx, crossCenter.dy - crossLen),
      Offset(crossCenter.dx, crossCenter.dy + crossLen * 0.8),
      paint,
    );
    canvas.drawLine(
      Offset(crossCenter.dx - crossLen * 0.7, crossCenter.dy - crossLen * 0.25),
      Offset(crossCenter.dx + crossLen * 0.7, crossCenter.dy - crossLen * 0.25),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
