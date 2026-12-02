import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Ino custom icon set — drawn in code on a consistent 24×24 grid,
/// 1.75 stroke, round caps and joins, outline style, minimal geometric.
///
/// No Material/Cupertino glyphs: every icon here shares one hand-drawn
/// language, so the UI stops looking like a default Flutter template.
/// Brand glyphs (Apple logo, Google "G") are the only exceptions and
/// still use Material icons where they appear.
enum AppIconKind {
  chat,
  chatFilled,
  mic,
  send,
  search,
  searchOff,
  home,
  settings,
  user,
  bell,
  bellOff,
  plus,
  file,
  pdf,
  spark,
  calendar,
  wrench,
  image,
  chevronRight,
  chevronDown,
  chevronLeft,
  close,
  check,
  checkCircle,
  moon,
  sun,
  globe,
  card,
  help,
  info,
  logout,
  edit,
  trash,
  filter,
  waveform,
  mail,
  folder,
  lock,
  eye,
  eyeOff,
  upload,
  download,
  refresh,
  star,
  lightbulb,
  shield,
  cloud,
  phone,
  phoneOff,
  archive,
  code,
  bolt,
  moreHoriz,
  moreVert,
  arrowBack,
  arrowForward,
  audioFile,
  table,
  palette,
  brain,
  robot,
  menu,
  play,
  pause,
}

/// A single custom icon, drawn with [CustomPainter].
///
/// Example: `AppIcon(AppIconKind.chat, size: 26)`.
/// Color defaults to the ambient [IconTheme] color.
/// Default size is 26 — icons must read clearly at a glance.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.kind, {
    super.key,
    this.size = 26,
    this.color,
  });

  final AppIconKind kind;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final Color effectiveColor =
        color ?? IconTheme.of(context).color ?? Colors.black;
    return CustomPaint(
      size: Size(size, size),
      painter: _AppIconPainter(kind, effectiveColor),
    );
  }
}

class _AppIconPainter extends CustomPainter {
  _AppIconPainter(this.kind, this.color);

  final AppIconKind kind;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width / 24.0;
    final Paint stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final Paint fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    Offset p(double x, double y) => Offset(x * s, y * s);
    void line(double x1, double y1, double x2, double y2) =>
        canvas.drawLine(p(x1, y1), p(x2, y2), stroke);
    void dot(double x, double y, double r) =>
        canvas.drawCircle(p(x, y), r * s, fill);
    void circle(double cx, double cy, double r) =>
        canvas.drawCircle(p(cx, cy), r * s, stroke);
    void rrect(double x, double y, double w, double h, double r) =>
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x * s, y * s, w * s, h * s),
            Radius.circular(r * s),
          ),
          stroke,
        );
    void arc(double cx, double cy, double r, double start, double sweep) =>
        canvas.drawArc(
          Rect.fromCircle(center: p(cx, cy), radius: r * s),
          start,
          sweep,
          false,
          stroke,
        );
    Path pathFrom(List<Offset> points) {
      final Path path = Path()..moveTo(points.first.dx, points.first.dy);
      for (var i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      return path;
    }

    switch (kind) {
      case AppIconKind.chat:
        final Path bubble = Path()
          ..addRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(3.5 * s, 4.5 * s, 17 * s, 12.5 * s),
              Radius.circular(4 * s),
            ),
          );
        canvas.drawPath(bubble, stroke);
        canvas.drawPath(
          pathFrom(<Offset>[p(9, 17), p(8, 20.5), p(12.5, 17)]),
          stroke,
        );
      case AppIconKind.chatFilled:
        final Path bubble = Path()
          ..addRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(3.5 * s, 4.5 * s, 17 * s, 12.5 * s),
              Radius.circular(4 * s),
            ),
          )
          ..moveTo(9 * s, 17 * s)
          ..lineTo(8 * s, 20.5 * s)
          ..lineTo(12.5 * s, 17 * s)
          ..close();
        canvas.drawPath(bubble, fill);
      case AppIconKind.mic:
        rrect(9, 3, 6, 11, 3);
        arc(12, 11.5, 6.5, 0.15 * math.pi, 0.7 * math.pi);
        line(12, 18, 12, 21);
        line(8.5, 21, 15.5, 21);
      case AppIconKind.send:
        line(12, 20, 12, 4.5);
        line(12, 4.5, 7, 9.5);
        line(12, 4.5, 17, 9.5);
      case AppIconKind.search:
        circle(11, 11, 6.5);
        line(15.8, 15.8, 20.5, 20.5);
      case AppIconKind.searchOff:
        circle(11, 11, 6.5);
        line(15.8, 15.8, 20.5, 20.5);
        line(4.5, 4.5, 19.5, 19.5);
      case AppIconKind.home:
        canvas.drawPath(
          pathFrom(<Offset>[p(4, 11.5), p(12, 4), p(20, 11.5)]),
          stroke,
        );
        canvas.drawPath(
          pathFrom(<Offset>[p(6, 9.5), p(6, 20), p(18, 20), p(18, 9.5)]),
          stroke,
        );
      case AppIconKind.settings:
        circle(12, 12, 3.2);
        for (var i = 0; i < 8; i++) {
          final double a = i * math.pi / 4;
          line(
            12 + 6.2 * math.cos(a),
            12 + 6.2 * math.sin(a),
            12 + 8.4 * math.cos(a),
            12 + 8.4 * math.sin(a),
          );
        }
      case AppIconKind.user:
        circle(12, 8, 3.6);
        canvas.drawPath(
          pathFrom(<Offset>[p(5, 20), p(5, 17.5)]),
          stroke,
        );
        arc(12, 20.5, 7, math.pi, math.pi);
      case AppIconKind.bell:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(18.5, 16),
            p(18.5, 11),
            p(17.8, 9.5),
          ]),
          stroke,
        );
        arc(12, 10, 6, math.pi * 1.05, math.pi * 0.9);
        canvas.drawPath(
          pathFrom(<Offset>[p(5.5, 16), p(5.5, 11), p(6.2, 9.5)]),
          stroke,
        );
        line(4.5, 16, 19.5, 16);
        arc(12, 19.2, 2, 0, math.pi);
      case AppIconKind.bellOff:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(18.5, 16),
            p(18.5, 11),
            p(17.8, 9.5),
          ]),
          stroke,
        );
        arc(12, 10, 6, math.pi * 1.05, math.pi * 0.9);
        line(4.5, 16, 19.5, 16);
        arc(12, 19.2, 2, 0, math.pi);
        line(4.5, 4.5, 19.5, 19.5);
      case AppIconKind.plus:
        line(12, 5, 12, 19);
        line(5, 12, 19, 12);
      case AppIconKind.file:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(6.5, 3.5),
            p(14, 3.5),
            p(18, 7.5),
            p(18, 20.5),
            p(6.5, 20.5),
            p(6.5, 3.5),
          ]),
          stroke,
        );
        canvas.drawPath(
          pathFrom(<Offset>[p(14, 3.5), p(14, 7.5), p(18, 7.5)]),
          stroke,
        );
      case AppIconKind.pdf:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(6.5, 3.5),
            p(14, 3.5),
            p(18, 7.5),
            p(18, 20.5),
            p(6.5, 20.5),
            p(6.5, 3.5),
          ]),
          stroke,
        );
        line(9.5, 12, 15, 12);
        line(9.5, 15.5, 15, 15.5);
      case AppIconKind.spark:
        // Minimal geometric mark: a small diamond outline with a solid
        // centre dot. Deliberately NOT the generic 4-point star.
        canvas.drawPath(
          pathFrom(<Offset>[p(12, 4), p(16.5, 12), p(12, 20), p(7.5, 12)]),
          stroke,
        );
        dot(12, 12, 1.4);
      case AppIconKind.calendar:
        rrect(4, 5.5, 16, 15, 2.5);
        line(4, 10.5, 20, 10.5);
        line(8.5, 3, 8.5, 7);
        line(15.5, 3, 15.5, 7);
      case AppIconKind.wrench:
        arc(16.5, 7.5, 4.5, math.pi * 0.75, math.pi * 1.1);
        line(13.5, 10.5, 6.5, 17.5);
        line(6.5, 17.5, 4.5, 19.5);
        line(13.5, 10.5, 15.5, 8.5);
      case AppIconKind.image:
        rrect(3.5, 5, 17, 14, 2.5);
        circle(9, 10, 1.8);
        canvas.drawPath(
          pathFrom(<Offset>[p(4, 17.5), p(9, 12.5), p(13, 16.5), p(16, 13.5), p(20, 17.5)]),
          stroke,
        );
      case AppIconKind.chevronRight:
        canvas.drawPath(
          pathFrom(<Offset>[p(9, 5), p(15.5, 12), p(9, 19)]),
          stroke,
        );
      case AppIconKind.chevronDown:
        canvas.drawPath(
          pathFrom(<Offset>[p(5, 9), p(12, 15.5), p(19, 9)]),
          stroke,
        );
      case AppIconKind.chevronLeft:
        canvas.drawPath(
          pathFrom(<Offset>[p(15, 5), p(8.5, 12), p(15, 19)]),
          stroke,
        );
      case AppIconKind.close:
        line(6, 6, 18, 18);
        line(18, 6, 6, 18);
      case AppIconKind.check:
        canvas.drawPath(
          pathFrom(<Offset>[p(5, 12.5), p(10, 17.5), p(19, 7)]),
          stroke,
        );
      case AppIconKind.checkCircle:
        circle(12, 12, 8.5);
        canvas.drawPath(
          pathFrom(<Offset>[p(8, 12.2), p(11, 15.2), p(16.2, 9)]),
          stroke,
        );
      case AppIconKind.moon:
        canvas.drawPath(
          Path()
            ..moveTo(19 * s, 13.5 * s)
            ..arcTo(
              Rect.fromCircle(center: p(12, 12), radius: 8 * s),
              0.35,
              math.pi * 1.15,
              false,
            ),
          stroke,
        );
        arc(12, 12, 8, -2.4, 1.2);
      case AppIconKind.sun:
        circle(12, 12, 4);
        for (var i = 0; i < 8; i++) {
          final double a = i * math.pi / 4;
          line(
            12 + 6.5 * math.cos(a),
            12 + 6.5 * math.sin(a),
            12 + 8.5 * math.cos(a),
            12 + 8.5 * math.sin(a),
          );
        }
      case AppIconKind.globe:
        circle(12, 12, 8.5);
        canvas.drawArc(
          Rect.fromCenter(center: p(12, 12), width: 7 * s, height: 17 * s),
          0,
          math.pi * 2,
          false,
          stroke,
        );
        line(3.5, 12, 20.5, 12);
      case AppIconKind.card:
        rrect(3, 6, 18, 12, 2.5);
        line(3, 10.5, 21, 10.5);
        line(6, 15, 10, 15);
      case AppIconKind.help:
        circle(12, 12, 8.5);
        arc(12, 10.2, 2.6, math.pi * 1.05, math.pi * 1.25);
        line(12, 13.8, 12, 15);
        dot(12, 17.4, 1.1);
      case AppIconKind.info:
        circle(12, 12, 8.5);
        line(12, 11, 12, 16.5);
        dot(12, 8, 1.1);
      case AppIconKind.logout:
        canvas.drawPath(
          pathFrom(<Offset>[p(13, 4.5), p(7, 4.5), p(5.5, 6), p(5.5, 18), p(7, 19.5), p(13, 19.5)]),
          stroke,
        );
        line(11, 12, 19.5, 12);
        line(16.5, 9, 19.5, 12);
        line(16.5, 15, 19.5, 12);
      case AppIconKind.edit:
        canvas.drawPath(
          pathFrom(<Offset>[p(4, 20), p(5, 16), p(16, 5), p(19, 8), p(8, 19), p(4, 20)]),
          stroke,
        );
        line(13.5, 7.5, 16.5, 10.5);
      case AppIconKind.trash:
        line(4.5, 6.5, 19.5, 6.5);
        canvas.drawPath(
          pathFrom(<Offset>[p(9, 6), p(9, 4.5), p(15, 4.5), p(15, 6)]),
          stroke,
        );
        canvas.drawPath(
          pathFrom(<Offset>[p(6.5, 6.5), p(7.5, 20), p(16.5, 20), p(17.5, 6.5)]),
          stroke,
        );
        line(10.2, 10, 10.2, 16);
        line(13.8, 10, 13.8, 16);
      case AppIconKind.filter:
        line(4, 6.5, 20, 6.5);
        line(7, 12, 17, 12);
        line(10, 17.5, 14, 17.5);
      case AppIconKind.waveform:
        line(5, 9, 5, 15);
        line(9, 6, 9, 18);
        line(12.5, 4, 12.5, 20);
        line(16, 6.5, 16, 17.5);
        line(20, 9, 20, 15);
      case AppIconKind.mail:
        rrect(3.5, 6, 17, 12, 2);
        canvas.drawPath(
          pathFrom(<Offset>[p(4.5, 7.5), p(12, 13.5), p(19.5, 7.5)]),
          stroke,
        );
      case AppIconKind.folder:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(3.5, 7),
            p(3.5, 6),
            p(5.5, 4.5),
            p(9.5, 4.5),
            p(11.5, 7),
            p(18.5, 7),
            p(20.5, 9),
            p(20.5, 17),
            p(18.5, 19.5),
            p(5.5, 19.5),
            p(3.5, 17.5),
            p(3.5, 7),
          ]),
          stroke,
        );
      case AppIconKind.lock:
        rrect(6, 11, 12, 9, 2);
        arc(12, 11, 3.5, math.pi, math.pi);
      case AppIconKind.eye:
        canvas.drawPath(
          Path()
            ..moveTo(3 * s, 12 * s)
            ..quadraticBezierTo(12 * s, 5 * s, 21 * s, 12 * s)
            ..quadraticBezierTo(12 * s, 19 * s, 3 * s, 12 * s),
          stroke,
        );
        circle(12, 12, 2.8);
      case AppIconKind.eyeOff:
        canvas.drawPath(
          Path()
            ..moveTo(3 * s, 12 * s)
            ..quadraticBezierTo(12 * s, 5 * s, 21 * s, 12 * s)
            ..quadraticBezierTo(12 * s, 19 * s, 3 * s, 12 * s),
          stroke,
        );
        circle(12, 12, 2.8);
        line(4.5, 4.5, 19.5, 19.5);
      case AppIconKind.upload:
        line(12, 16, 12, 5);
        line(12, 5, 7.5, 9.5);
        line(12, 5, 16.5, 9.5);
        line(5, 20, 19, 20);
      case AppIconKind.download:
        line(12, 4.5, 12, 15);
        line(12, 15, 7.5, 10.5);
        line(12, 15, 16.5, 10.5);
        line(5, 20, 19, 20);
      case AppIconKind.refresh:
        arc(12, 12, 7.5, -0.4, math.pi * 1.5);
        canvas.drawPath(
          pathFrom(<Offset>[p(19.5, 4.5), p(19.5, 8.5), p(15.5, 8.5)]),
          stroke,
        );
      case AppIconKind.star:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(12, 4.5),
            p(14.2, 9.3),
            p(19.5, 10),
            p(15.7, 13.7),
            p(16.6, 19),
            p(12, 16.4),
            p(7.4, 19),
            p(8.3, 13.7),
            p(4.5, 10),
            p(9.8, 9.3),
            p(12, 4.5),
          ]),
          stroke,
        );
      case AppIconKind.lightbulb:
        canvas.drawPath(
          Path()
            ..moveTo(12 * s, 3.5 * s)
            ..arcTo(
              Rect.fromCircle(center: p(12, 9), radius: 5.5 * s),
              -math.pi / 2,
              math.pi * 1.35,
              false,
            ),
          stroke,
        );
        line(9.5, 18, 14.5, 18);
        line(10.5, 21, 13.5, 21);
      case AppIconKind.shield:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(12, 3.5),
            p(19, 6),
            p(19, 12),
            p(17, 16.5),
            p(12, 20.5),
            p(7, 16.5),
            p(5, 12),
            p(5, 6),
            p(12, 3.5),
          ]),
          stroke,
        );
        canvas.drawPath(
          pathFrom(<Offset>[p(9, 12), p(11, 14), p(15.5, 9.5)]),
          stroke,
        );
      case AppIconKind.cloud:
        canvas.drawPath(
          Path()
            ..moveTo(6.5 * s, 18.5 * s)
            ..arcTo(
              Rect.fromCircle(center: p(8, 14.5), radius: 4 * s),
              math.pi * 0.5,
              math.pi * 1.2,
              false,
            )
            ..arcTo(
              Rect.fromCircle(center: p(14.5, 12), radius: 5 * s),
              math.pi * 0.9,
              math.pi * 1.2,
              false,
            )
            ..arcTo(
              Rect.fromCircle(center: p(18, 15.5), radius: 3.5 * s),
              math.pi * 1.4,
              math.pi * 0.9,
              false,
            )
            ..lineTo(6.5 * s, 18.5 * s),
          stroke,
        );
      case AppIconKind.phone:
        rrect(7, 3.5, 10, 17, 2.5);
        line(10.5, 18, 13.5, 18);
      case AppIconKind.phoneOff:
        rrect(7, 3.5, 10, 17, 2.5);
        line(10.5, 18, 13.5, 18);
        line(4.5, 4.5, 19.5, 19.5);
      case AppIconKind.archive:
        rrect(4, 4.5, 16, 4, 1);
        canvas.drawPath(
          pathFrom(<Offset>[p(5, 8.5), p(5, 19), p(6.5, 20.5), p(17.5, 20.5), p(19, 19), p(19, 8.5)]),
          stroke,
        );
        line(10, 13.5, 14, 13.5);
      case AppIconKind.code:
        canvas.drawPath(
          pathFrom(<Offset>[p(8.5, 8), p(4.5, 12), p(8.5, 16)]),
          stroke,
        );
        canvas.drawPath(
          pathFrom(<Offset>[p(15.5, 8), p(19.5, 12), p(15.5, 16)]),
          stroke,
        );
      case AppIconKind.bolt:
        canvas.drawPath(
          pathFrom(<Offset>[
            p(13, 3.5),
            p(6, 13.5),
            p(10.5, 13.5),
            p(10.5, 20.5),
            p(17.5, 10.5),
            p(13, 10.5),
            p(13, 3.5),
          ]),
          stroke,
        );
      case AppIconKind.moreHoriz:
        dot(6, 12, 1.5);
        dot(12, 12, 1.5);
        dot(18, 12, 1.5);
      case AppIconKind.moreVert:
        dot(12, 6, 1.5);
        dot(12, 12, 1.5);
        dot(12, 18, 1.5);
      case AppIconKind.arrowBack:
        line(19, 12, 5, 12);
        line(9, 8, 5, 12);
        line(9, 16, 5, 12);
      case AppIconKind.arrowForward:
        line(5, 12, 19, 12);
        line(15, 8, 19, 12);
        line(15, 16, 19, 12);
      case AppIconKind.audioFile:
        dot(8, 17.5, 2.5);
        line(10.5, 17.5, 10.5, 6);
        line(10.5, 6, 17, 4.5);
        line(17, 4.5, 17, 12);
      case AppIconKind.table:
        rrect(4, 5, 16, 14, 2);
        line(4, 10, 20, 10);
        line(4, 14.5, 20, 14.5);
        line(12, 10, 12, 19);
      case AppIconKind.palette:
        circle(12, 12, 8.5);
        dot(9.5, 9.5, 1.2);
        dot(14.5, 9.5, 1.2);
        dot(12, 14.8, 1.2);
      case AppIconKind.brain:
        circle(12, 11, 7);
        line(9, 17, 9, 20.5);
        line(15, 17, 15, 20.5);
        canvas.drawPath(
          pathFrom(<Offset>[p(12, 7.5), p(13.8, 11), p(12, 14.5), p(10.2, 11)]),
          stroke,
        );
        dot(12, 11, 1.0);
      case AppIconKind.robot:
        rrect(5, 7.5, 14, 11, 3);
        dot(9.5, 12, 1.3);
        dot(14.5, 12, 1.3);
        line(9.5, 15.5, 14.5, 15.5);
        line(12, 7.5, 12, 4.5);
        dot(12, 3.8, 1.1);
      case AppIconKind.menu:
        line(4, 7, 20, 7);
        line(4, 12, 20, 12);
        line(4, 17, 14, 17);
      case AppIconKind.play:
        canvas.drawPath(
          pathFrom(<Offset>[p(8, 5.5), p(19, 12), p(8, 18.5), p(8, 5.5)]),
          stroke,
        );
      case AppIconKind.pause:
        line(9, 6, 9, 18);
        line(15, 6, 15, 18);
    }
  }

  @override
  bool shouldRepaint(covariant _AppIconPainter oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.color != color;
}
