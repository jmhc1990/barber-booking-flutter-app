import 'package:flutter/material.dart';

/// Logo ALTERNATIVO de StyleSync, estilo peluqueria speakeasy vintage
/// premium: arco art deco verde oscuro, filete dorado y las tijeras.
/// Diseno original. No sustituye al logo actual hasta el OK de Jose.
class StyleSyncLogo extends StatelessWidget {
  const StyleSyncLogo({super.key, this.size = 96});

  final double size;

  static const _gold = Color(0xFFD4AF37);
  static const _goldSoft = Color(0xFFB8912F);

  @override
  Widget build(BuildContext context) {
    final arch = BorderRadius.only(
      topLeft: Radius.circular(size * 0.5),
      topRight: Radius.circular(size * 0.5),
      bottomLeft: Radius.circular(size * 0.08),
      bottomRight: Radius.circular(size * 0.08),
    );
    return Semantics(
      label: 'Logo alternativo de StyleSync',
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
                borderRadius: arch,
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF17352B), Color(0xFF0B0F0D)],
                ),
                border: Border.all(color: _gold, width: size * 0.028),
                boxShadow: [
                  BoxShadow(
                    color: _gold.withValues(alpha: 0.3),
                    blurRadius: size * 0.2,
                    spreadRadius: size * 0.015,
                  ),
                ],
              ),
            ),
            Container(
              width: size * 0.86,
              height: size * 0.9,
              decoration: BoxDecoration(
                borderRadius: arch,
                border: Border.all(
                  color: _goldSoft.withValues(alpha: 0.7),
                  width: 1,
                ),
              ),
            ),
            Positioned(top: size * 0.1, child: _diamond(size)),
            Icon(Icons.content_cut, size: size * 0.44, color: _gold),
            Positioned(bottom: size * 0.07, child: _diamond(size)),
          ],
        ),
      ),
    );
  }

  Widget _diamond(double size) {
    final side = size * 0.065;
    return Transform.rotate(
      angle: 0.7853981633974483,
      child: Container(width: side, height: side, color: _gold),
    );
  }
}
