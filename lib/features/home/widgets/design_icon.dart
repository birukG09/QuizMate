import 'package:material_ui/material_ui.dart';

/// The line icons from the Figma design, drawn on its 24 x 24 grid.
enum DesignGlyph { home, book, plus, brain, user, bell, camera, image }

class DesignIcon extends StatelessWidget {
  const DesignIcon(
    this.glyph, {
    super.key,
    required this.color,
    this.size = 20,
  });

  final DesignGlyph glyph;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GlyphPainter(glyph, color),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  const _GlyphPainter(this.glyph, this.color);

  final DesignGlyph glyph;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24, size.height / 24);
    canvas.drawPath(
      _path(),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  Path _path() {
    final path = Path();

    void line(double dx, double dy) => path.relativeLineTo(dx, dy);
    void arc(double dx, double dy, double radius, {bool clockwise = true}) {
      path.relativeArcToPoint(
        Offset(dx, dy),
        radius: Radius.circular(radius),
        clockwise: clockwise,
      );
    }

    void circle(double x, double y, double radius) {
      path.addOval(Rect.fromCircle(center: Offset(x, y), radius: radius));
    }

    switch (glyph) {
      case DesignGlyph.home:
        path.moveTo(3, 11);
        path.lineTo(12, 4);
        line(9, 7);
        line(0, 9);
        line(-6, 0);
        line(0, -6);
        line(-6, 0);
        line(0, 6);
        line(-6, 0);
        path.close();
      case DesignGlyph.book:
        path.moveTo(4, 5);
        line(6, 0);
        arc(3, 3, 3);
        line(0, 12);
        arc(-3, -3, 3, clockwise: false);
        line(-6, 0);
        path.close();
        path.moveTo(20, 5);
        line(-4, 0);
        arc(-3, 3, 3, clockwise: false);
        line(0, 12);
        arc(3, -3, 3);
        line(4, 0);
        path.close();
      case DesignGlyph.plus:
        path.moveTo(12, 5);
        line(0, 14);
        path.moveTo(5, 12);
        line(14, 0);
      case DesignGlyph.brain:
        path.moveTo(9, 4);
        arc(-5, 3, 3, clockwise: false);
        arc(-1, 7, 4, clockwise: false);
        arc(6, 5, 4, clockwise: false);
        path.lineTo(9, 4);
        path.close();
        path.moveTo(15, 4);
        arc(5, 3, 3);
        arc(1, 7, 4);
        arc(-6, 5, 4);
        path.lineTo(15, 4);
        path.close();
      case DesignGlyph.user:
        circle(12, 7, 4);
        path.moveTo(4, 21);
        line(0, -2);
        arc(16, 0, 8);
        line(0, 2);
      case DesignGlyph.bell:
        path.moveTo(18, 9);
        arc(-12, 0, 6, clockwise: false);
        path.relativeCubicTo(0, 6, -3, 7, -3, 9);
        line(18, 0);
        path.relativeCubicTo(0, -2, -3, -3, -3, -9);
        path.moveTo(10, 21);
        line(4, 0);
      case DesignGlyph.camera:
        path.moveTo(4, 8);
        line(3, 0);
        line(2, -3);
        line(6, 0);
        line(2, 3);
        line(3, 0);
        line(0, 11);
        line(-16, 0);
        path.close();
        circle(12, 13, 3);
      case DesignGlyph.image:
        path.addRect(const Rect.fromLTWH(4, 5, 16, 14));
        path.moveTo(4, 16);
        line(5, -5);
        line(4, 4);
        line(2, -2);
        line(5, 5);
        path.moveTo(15, 9);
        line(0.01, 0);
    }
    return path;
  }

  @override
  bool shouldRepaint(_GlyphPainter oldDelegate) =>
      oldDelegate.glyph != glyph || oldDelegate.color != color;
}
