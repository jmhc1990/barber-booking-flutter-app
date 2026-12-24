import 'package:flutter/material.dart';

/// Logo de StyleSync: las tijeras originales de inicio con un toque
/// premium vintage (doble aro dorado y rombos decorativos).
class StyleSyncLogo extends StatelessWidget {
  const StyleSyncLogo({super.key, this.size = 96});

  final double size;

  static const _gold = Color(0xFFD4AF37);
  static const _goldSoft = Color(0xFFB8912F);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Logo de StyleSync',
      image: true,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const RadialGradient(
                  colors: [Color(0xFF2A2114), Color(0xFF14100B)],
                ),
                border: Border.all(color: _gold, width: size * 0.028),
                boxShadow: [
                  BoxShadow(
                    color: _gold.withValues(alpha: 0.35),
                    blurRadius: size * 0.22,
                    spreadRadius: size * 0.02,
                  ),
                ],
              ),
            ),
            Container(
              width: size * 0.86,
              height: size * 0.86,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _goldSoft.withValues(alpha: 0.65),
                  width: 1,
                ),
              ),
            ),
            Icon(Icons.content_cut, size: size * 0.46, color: _gold),
            Positioned(top: size * 0.045, child: _diamond(size)),
            Positioned(bottom: size * 0.045, child: _diamond(size)),
          ],
        ),
      ),
    );
  }

  Widget _diamond(double size) {
    final side = size * 0.07;
    return Transform.rotate(
      angle: 0.7853981633974483,
      child: Container(width: side, height: side, color: _gold),
    );
  }
}
