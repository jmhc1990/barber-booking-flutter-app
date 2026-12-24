import 'package:flutter/material.dart';

/// Logo correcto de StyleSync: calavera con cuernos, tatuaje vintage,
/// tijeras formando ojos/nariz y fondo de barberia speakeasy.
/// Sustituye al primer logo speakeasy publicado.
class StyleSyncLogo extends StatelessWidget {
  const StyleSyncLogo({super.key, this.size = 96});
  final double size;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Logo de TuBarbería: calavera con cuernos y tijeras en ojos y '
          'nariz, tatuaje vintage sobre fondo de barberia speakeasy',
      image: true,
      child: SizedBox(
        width: size,
        height: size,
        child: const CustomPaint(painter: _SkullLogoPainter()),
      ),
    );
  }
}

/// Fondo web distinto al del logo: interior de barberia vintage
/// (espejos de arco, lamparas Edison, estanterias, sillones y poste).
/// Va detras del login, atenuado en el centro para no taparlo.
class VintageBarberBackground extends StatelessWidget {
  const VintageBarberBackground({
    super.key,
    required this.isDark,
    required this.child,
  });
  final bool isDark;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(painter: _VintageBarberPainter(isDark)),
          ),
        ),
        child,
      ],
    );
  }
}

const _ink = Color(0xFF10231E);
const _deep = Color(0xFF0B1714);
const _teal = Color(0xFF173B32);
const _gold = Color(0xFFC9A227);
const _goldSoft = Color(0xFFE7C873);
const _bone = Color(0xFFF1E6CC);
const _boneShade = Color(0xFFD8C49A);
const _red = Color(0xFF9E2B25);
Paint _fill(Color c) => Paint()..color = c;
Paint _stroke(Color c, double w) => Paint()
  ..color = c
  ..style = PaintingStyle.stroke
  ..strokeWidth = w
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;
class _SkullLogoPainter extends CustomPainter {
  const _SkullLogoPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 512;
    canvas.save();
    canvas.scale(s);
    canvas.translate((size.width / s - 512) / 2, (size.height / s - 512) / 2);
    _scene(canvas);
    _horns(canvas);
    _skull(canvas);
    _scissors(canvas);
    canvas.restore();
  }

  void _scene(Canvas c) {
    final arch = RRect.fromRectAndCorners(
      const Rect.fromLTWH(8, 8, 496, 496),
      topLeft: const Radius.circular(248),
      topRight: const Radius.circular(248),
      bottomLeft: const Radius.circular(36),
      bottomRight: const Radius.circular(36),
    );
    c.clipRRect(arch);
    c.drawRect(const Rect.fromLTWH(0, 0, 512, 512), _fill(_deep));
    c.drawRect(const Rect.fromLTWH(0, 0, 512, 360), _fill(_teal));
    final brick = _stroke(const Color(0xFF0E2A22), 3);
    for (var y = 52.0; y < 380; y += 42) {
      c.drawLine(Offset(0, y), Offset(512, y), brick);
      for (var x = (y ~/ 42).isEven ? 34.0 : 88.0; x < 512; x += 108) {
        c.drawLine(Offset(x, y), Offset(x, y + 42), brick);
      }
    }
    final ray = _stroke(_gold.withValues(alpha: 0.35), 7);
    for (final d in const [
      Offset(-190, -120),
      Offset(-150, -175),
      Offset(-80, -205),
      Offset(0, -215),
      Offset(80, -205),
      Offset(150, -175),
      Offset(190, -120),
    ]) {
      c.drawLine(const Offset(256, 268), Offset(256, 268) + d, ray);
    }
    for (final x in const [38.0, 410.0]) {
      c.drawRect(Rect.fromLTWH(x, 196, 64, 8), _fill(_gold));
      c.drawRect(Rect.fromLTWH(x, 286, 64, 8), _fill(_gold));
      for (var i = 0; i < 3; i++) {
        final bx = x + 6 + i * 20;
        c.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(bx, 158 - (i % 2) * 12, 13, 38 + (i % 2) * 12),
            const Radius.circular(5),
          ),
          _fill(i.isEven ? _red : _goldSoft),
        );
        c.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(bx, 252 - (i % 2) * 10, 13, 34 + (i % 2) * 10),
            const Radius.circular(5),
          ),
          _fill(i.isEven ? _goldSoft : _red),
        );
      }
      c.drawLine(Offset(x + 32, 0), Offset(x + 32, 74), _stroke(_gold, 4));
      c.drawCircle(Offset(x + 32, 92), 30, _fill(_gold.withValues(alpha: .22)));
      c.drawCircle(Offset(x + 32, 92), 13, _fill(_goldSoft));
    }
    c.drawRect(const Rect.fromLTWH(0, 430, 512, 82), _fill(const Color(0xFF241610)));
    c.drawRRect(arch.deflate(7), _stroke(_gold, 9));
    c.drawRRect(arch.deflate(24), _stroke(_goldSoft.withValues(alpha: .65), 3));
  }

  Path _horn(bool left) {
    final m = left ? 1.0 : -1.0;
    double x(double v) => 256 + m * (v - 256);
    return Path()
      ..moveTo(x(196), 176)
      ..cubicTo(x(118), 168, x(72), 108, x(66), 42)
      ..cubicTo(x(104), 92, x(150), 118, x(206), 126)
      ..cubicTo(x(224), 142, x(218), 168, x(196), 176)
      ..close();
  }

  void _horns(Canvas c) {
    for (final left in const [true, false]) {
      final horn = _horn(left);
      c.drawPath(horn, _fill(_boneShade));
      c.drawPath(horn, _stroke(_ink, 7));
      final m = left ? 1.0 : -1.0;
      double x(double v) => 256 + m * (v - 256);
      for (final t in const [0.0, 1.0, 2.0]) {
        c.drawArc(
          Rect.fromCenter(center: Offset(x(150 - t * 26), 132 - t * 26), width: 74, height: 54),
          left ? 3.5 : -0.4,
          1.5,
          false,
          _stroke(_ink.withValues(alpha: .55), 5),
        );
      }
    }
  }
  void _skull(Canvas c) {
    final skull = Path()
      ..moveTo(256, 104)
      ..cubicTo(346, 104, 398, 166, 392, 248)
      ..cubicTo(388, 300, 366, 322, 344, 338)
      ..lineTo(340, 404)
      ..cubicTo(338, 436, 312, 452, 256, 452)
      ..cubicTo(200, 452, 174, 436, 172, 404)
      ..lineTo(168, 338)
      ..cubicTo(146, 322, 124, 300, 120, 248)
      ..cubicTo(114, 166, 166, 104, 256, 104)
      ..close();
    c.drawPath(skull, _fill(_bone));
    c.drawPath(skull, _stroke(_ink, 8));
    final tat = _stroke(_red, 6);
    c.drawPath(
      Path()
        ..moveTo(256, 126)
        ..lineTo(282, 156)
        ..lineTo(256, 188)
        ..lineTo(230, 156)
        ..close(),
      tat,
    );
    c.drawCircle(const Offset(256, 156), 8, _fill(_gold));
    for (final dx in const [-52.0, 52.0]) {
      c.drawCircle(Offset(256 + dx, 142), 6, _fill(_red));
      c.drawArc(Rect.fromCenter(center: Offset(256 + dx * 1.9, 316), width: 52, height: 52), 0.4, 4.6, false, tat);
      c.drawArc(Rect.fromCenter(center: Offset(256 + dx * 1.9, 316), width: 28, height: 28), 0.4, 4.6, false, _stroke(_ink, 5));
    }
    for (final dx in const [-72.0, 72.0]) {
      c.drawOval(Rect.fromCenter(center: Offset(256 + dx, 244), width: 96, height: 104), _fill(_ink));
    }
    c.drawPath(Path()..moveTo(256, 276)..lineTo(284, 330)..lineTo(228, 330)..close(), _fill(_ink));
    c.drawLine(const Offset(190, 392), const Offset(322, 392), _stroke(_ink, 7));
    for (var x = 206.0; x <= 306; x += 25) {
      c.drawLine(Offset(x, 392), Offset(x, 440), _stroke(_ink, 6));
    }
    c.drawPath(Path()..moveTo(330, 150)..lineTo(312, 182)..lineTo(330, 204), _stroke(_ink.withValues(alpha: .6), 5));
  }

  void _scissors(Canvas c) {
    final blade = _stroke(_goldSoft, 13);
    c.drawLine(const Offset(196, 252), const Offset(318, 356), blade);
    c.drawLine(const Offset(316, 252), const Offset(194, 356), blade);
    c.drawLine(const Offset(196, 252), const Offset(318, 356), _stroke(_ink, 3));
    c.drawLine(const Offset(316, 252), const Offset(194, 356), _stroke(_ink, 3));
    for (final dx in const [-72.0, 72.0]) {
      c.drawCircle(Offset(256 + dx, 244), 27, _stroke(_gold, 11));
      c.drawCircle(Offset(256 + dx, 244), 7, _fill(_red));
    }
    c.drawCircle(const Offset(256, 304), 13, _fill(_gold));
    c.drawCircle(const Offset(256, 304), 13, _stroke(_ink, 4));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
class _VintageBarberPainter extends CustomPainter {
  const _VintageBarberPainter(this.isDark);
  final bool isDark;
  @override
  void paint(Canvas c, Size size) {
    final w = size.width;
    final h = size.height;
    final wall = isDark ? const Color(0xFF18332B) : const Color(0xFFE8D9BC);
    final wallLow = isDark ? const Color(0xFF0D1F1A) : const Color(0xFFCBB489);
    final wood = isDark ? const Color(0xFF2A1A10) : const Color(0xFF7A5230);
    final line = (isDark ? Colors.black : const Color(0xFF8A6D45)).withValues(alpha: 0.35);
    c.drawRect(Offset.zero & size, _fill(wall));
    for (var y = 26.0; y < h * 0.62; y += 34) {
      c.drawLine(Offset(0, y), Offset(w, y), _stroke(line, 2));
      for (var x = (y ~/ 34).isEven ? 30.0 : 82.0; x < w; x += 104) {
        c.drawLine(Offset(x, y), Offset(x, y + 34), _stroke(line, 2));
      }
    }
    c.drawRect(Rect.fromLTWH(0, h * 0.62, w, h * 0.38), _fill(wallLow));
    c.drawRect(Rect.fromLTWH(0, h * 0.62, w, 10), _fill(_gold));
    final mirrorW = (w * 0.24).clamp(90.0, 260.0);
    for (var i = 0; i < 3; i++) {
      final cx = w * (0.2 + i * 0.3);
      final rect = Rect.fromCenter(center: Offset(cx, h * 0.34), width: mirrorW, height: h * 0.42);
      final arch = RRect.fromRectAndCorners(rect, topLeft: Radius.circular(mirrorW / 2), topRight: Radius.circular(mirrorW / 2), bottomLeft: const Radius.circular(12), bottomRight: const Radius.circular(12));
      c.drawRRect(arch, _fill(isDark ? const Color(0xFF274E43) : const Color(0xFFF4EAD2)));
      c.drawRRect(arch, _stroke(_gold, 7));
      c.drawLine(Offset(rect.left + mirrorW * 0.28, rect.bottom - 18), Offset(rect.left + mirrorW * 0.62, rect.top + 34), _stroke(Colors.white.withValues(alpha: isDark ? 0.16 : 0.5), 16));
      c.drawRect(Rect.fromLTWH(cx - mirrorW / 2, h * 0.58, mirrorW, 8), _fill(wood));
      for (var b = 0; b < 4; b++) {
        final bx = cx - mirrorW / 2 + 12 + b * (mirrorW - 24) / 4;
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(bx, h * 0.58 - 34 - (b % 2) * 10, 14, 34 + (b % 2) * 10), const Radius.circular(5)), _fill(b.isEven ? _red : _goldSoft));
      }
    }
    for (var i = 0; i < 4; i++) {
      final x = w * (0.12 + i * 0.25);
      c.drawLine(Offset(x, 0), Offset(x, h * 0.1), _stroke(_gold, 3));
      c.drawCircle(Offset(x, h * 0.13), 42, _fill(_gold.withValues(alpha: 0.2)));
      c.drawCircle(Offset(x, h * 0.13), 13, _fill(_goldSoft));
    }
    for (final x in [18.0, w - 46]) {
      final pole = RRect.fromRectAndRadius(Rect.fromLTWH(x, h * 0.24, 28, h * 0.42), const Radius.circular(14));
      c.save();
      c.clipRRect(pole);
      c.drawRect(pole.outerRect, _fill(_bone));
      for (var y = h * 0.2; y < h * 0.7; y += 44) {
        c.drawPath(Path()..moveTo(x - 4, y)..lineTo(x + 32, y + 22)..lineTo(x + 32, y + 40)..lineTo(x - 4, y + 18)..close(), _fill(_red));
      }
      c.restore();
      c.drawRRect(pole, _stroke(_gold, 4));
    }
    for (final left in const [true, false]) {
      final cx = left ? w * 0.13 : w * 0.87;
      final chair = isDark ? const Color(0xFF08120F) : const Color(0xFF5C3D22);
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.8), width: 120, height: 130), const Radius.circular(26)), _fill(chair));
      c.drawRect(Rect.fromCenter(center: Offset(cx, h * 0.93), width: 16, height: 70), _fill(_gold));
      c.drawOval(Rect.fromCenter(center: Offset(cx, h * 0.985), width: 110, height: 22), _fill(_gold));
    }
    for (var i = -4; i <= 4; i++) {
      c.drawLine(Offset(w / 2 + i * w * 0.06, h * 0.86), Offset(w / 2 + i * w * 0.22, h), _stroke(line, 3));
    }
    final veil = Paint()
      ..shader = RadialGradient(colors: [
        (isDark ? Colors.black : const Color(0xFFFFF6E3)).withValues(alpha: 0.86),
        (isDark ? Colors.black : const Color(0xFFFFF6E3)).withValues(alpha: 0.25),
      ]).createShader(Offset.zero & size);
    c.drawRect(Offset.zero & size, veil);
  }

  @override
  bool shouldRepaint(covariant _VintageBarberPainter oldDelegate) => oldDelegate.isDark != isDark;
}
