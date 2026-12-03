import 'dart:math' as math;
import 'dart:ui';

import 'package:any_borders/any_borders.dart';
import 'package:any_borders/any_extras.dart';
import 'package:flutter_test/flutter_test.dart';

import 'corner_matrix_test.dart' show closePoint, contour;

const size = Size(200, 100);
const teal = Color(0xff2e685f), blue = Color(0xff57b7cf);
AnyTabDecoration tabWithBorder(double alignment,
        {AnyCorner corner = const RoundedCorner(radius: 30)}) =>
    AnyTabDecoration(
        border: AnyBoxBorder(
            corners: corner,
            sides: AnySide(width: 8, align: alignment, color: teal)));

// A slit in a rectangle leaves two straight rails on either side of its tip.
// The outer outline encloses the slit; the inset opens it into a visible cut.
const slitVertices = [
  Offset.zero,
  Offset(100, 0),
  Offset(100, 60),
  Offset(100, 0),
  Offset(200, 0),
  Offset(200, 100),
  Offset(0, 100),
];

class _Slit extends AnyDecoration {
  const _Slit(AnyBorder border) : super(border: border);

  @override
  List<AnyPoint> buildPoints(Rect bounds, TextDirection? direction,
          AnyBorder border, List<double> sideOffsets) =>
      [
        for (final (i, vertex) in slitVertices.indexed)
          i == 2
              ? point(vertex, border: border, side: border.sides)
              : AnyPoint(
                  point: vertex,
                  shape: const RoundedCorner(),
                  side: border.sides)
      ];
}

void main() {
  test('a straight join across the closing edge rounds in either winding', () {
    const vertices = [
      Offset(30, 0),
      Offset(70, 0),
      Offset(100, 0),
      Offset(100, 60),
      Offset(0, 60),
      Offset.zero,
    ];
    const inset = AnySide(width: 12, color: teal);
    const outset = AnySide(width: 20, align: AnySide.alignOutside, color: blue);
    const sides = [inset, outset, outset, inset, outset, outset];
    Offset rotate(Offset p) =>
        Offset(.8 * p.dx - .6 * p.dy, .6 * p.dx + .8 * p.dy);
    for (final reversed in [false, true]) {
      final c = contour([
        for (final i in reversed ? [0, 5, 4, 3, 2, 1] : [0, 1, 2, 3, 4, 5])
          AnyPoint(
              point: rotate(vertices[i]),
              shape: const RoundedCorner(radius: 12),
              side: sides[reversed ? (i - 1) % vertices.length : i])
      ]);
      final paints = c.regions(backgroundMerge: false).regions;
      for (final (band, y) in [
        (c.outerCorners, -10.0),
        (c.innerCorners, 6.0)
      ]) {
        final join = band.first;
        closePoint(join.frame.vertex, rotate(Offset(30, y)));
        expect(join.circleRadius, 12);
        final before = join.start - band.last.end;
        final after = band[1].start - join.end;
        closePoint(join.tangentAt(0), before / before.distance);
        closePoint(join.tangentAt(1), after / after.distance);
      }
      for (var x = 26.23; x < 34; x += .73) {
        for (var y = -8.4; y < 4; y += 1.7) {
          expect(paints.where((r) => r.$2.contains(rotate(Offset(x, y)))),
              hasLength(1));
        }
      }
    }
  });

  for (final (style, depth) in [
    (const RoundedCorner(), 1.0),
    (const BevelCorner(), 0.0),
    (const InverseRoundedCorner(), -1.0),
  ]) {
    test(
        '${style.runtimeType} handles unequal and one-sided offsets on a rotated reversal',
        () {
      final tab = tabWithBorder(0).points(Offset.zero & size, null);
      Offset rotate(Offset p) =>
          Offset(.8 * p.dx - .6 * p.dy + 17, .6 * p.dx + .8 * p.dy - 11);
      for (final width in [0.0, 6.0]) {
        final sides = [for (final p in tab) p.side];
        sides[0] = sides[0].copyWith(width: width);
        sides[5] = sides[5].copyWith(width: 14, align: AnySide.alignOutside);
        for (final reversed in [false, true]) {
          final c = contour([
            for (final i in reversed ? [0, 5, 4, 3, 2, 1] : [0, 1, 2, 3, 4, 5])
              AnyPoint(
                  point: rotate(tab[i].point),
                  shape: i == 0 ? style : tab[i].shape,
                  side: sides[reversed ? (i - 1) % tab.length : i])
          ]);
          final cap = c.outerCorners.first;
          final center = Offset(-30, 100 + (14 - width / 2) / 2);
          final radius = (14 + width / 2) / 2;
          final middle = center - Offset(depth * radius, 0);
          closePoint(cap.pointAt(.5), rotate(middle));
          if (depth == 0) {
            expect(cap.segments.single.isLine, isTrue);
          } else {
            expect(cap.circleRadius, closeTo(radius, .001));
            closePoint(cap.center!, rotate(center));
            closePoint(cap.tangentAt(0), -c.frames.first.previousRay * depth);
            closePoint(cap.tangentAt(1), c.frames.first.nextRay * depth);
          }
          closePoint(c.zeroCorners.first.start, rotate(tab.first.point));
          closePoint(c.zeroCorners.first.end, rotate(tab.first.point));
          final border = c.regions(backgroundMerge: false).regions.single.$2;
          expect(border.contains(rotate(middle + const Offset(.2, 0))), isTrue);
          expect(
              border.contains(rotate(middle - const Offset(.2, 0))), isFalse);
        }
      }
    });

    test(
        '${style.runtimeType} shapes the painted end of a slit in either winding',
        () {
      const side = AnySide(width: 10, align: AnySide.alignCenter, color: teal);
      final points = _Slit(AnyBorder(corners: style, sides: side))
          .points(Offset.zero & size, null);
      for (final reversed in [false, true]) {
        final c = contour(reversed ? points.reversed.toList() : points);
        final i = reversed ? points.length - 1 - 2 : 2;
        final cap = c.innerCorners[i];
        final inner = c.pathFor(AnyShapeBase.innerBorder);
        final border = c.regions(backgroundMerge: false).regions.single.$2;
        closePoint(cap.start, Offset(reversed ? 105 : 95, 60));
        closePoint(cap.end, Offset(reversed ? 95 : 105, 60));
        closePoint(cap.pointAt(.5), Offset(100, 60.0 + 5 * depth));
        expect(cap.segments.every((s) => s.isLine), depth == 0);
        for (final dx in [-4.0, -2.0, 2.0, 4.0]) {
          final y = 60 + depth * math.sqrt(25 - dx * dx);
          final above = Offset(100 + dx, y - .15),
              below = Offset(100 + dx, y + .15);
          expect(inner.contains(above), isFalse);
          expect(inner.contains(below), isTrue);
          expect(border.contains(above), isTrue);
          expect(border.contains(below), isFalse);
        }
        closePoint(c.zeroCorners[i].pointAt(.5), slitVertices[2]);
      }
    });
  }

  test(
      'tab feet inherit their own bottom corner and independent boundary overrides',
      () {
    const bevel = BevelCorner(radius: 30),
        inverse = InverseRoundedCorner(radius: 30);
    const rounded = RoundedCorner(radius: 30);
    const tab = AnyTabDecoration(
        border: AnyBoxBorder(
            corners: rounded,
            bottomLeft: bevel,
            bottomRight: inverse,
            outerCorners: inverse,
            outerBottomRight: bevel,
            innerCorners: bevel,
            innerBottomLeft: rounded,
            sides: AnySide(width: 8, align: AnySide.alignCenter)));
    final c = tab.buildContour(size, null);
    final points = tab.points(Offset.zero & size, null);
    for (final (i, shape, outer, inner) in [
      (0, bevel, inverse, rounded),
      (5, inverse, bevel, bevel)
    ]) {
      expect((points[i].shape, points[i].outer, points[i].inner),
          (shape, outer, inner));
      expect(c.outerCorners[i].source.runtimeType, outer.runtimeType);
      expect(c.innerCorners[i].source.runtimeType, inner.runtimeType);
      expect(c.outerCorners[i].segments.every((s) => s.isLine),
          outer is BevelCorner);
      expect(c.innerCorners[i].segments.every((s) => s.isLine),
          inner is BevelCorner);
      closePoint(c.zeroCorners[i].start, c.frames[i].vertex);
      closePoint(c.zeroCorners[i].end, c.frames[i].vertex);
    }
  });

  test('outside caps meet the displaced flank when it consumes the return rail',
      () {
    const tip = Offset(-30, 100), start = Offset(-30, 108);
    for (final corner in [
      const BevelCorner(radius: 30),
      const InverseRoundedCorner(radius: 30)
    ]) {
      final c = tabWithBorder(AnySide.alignOutside, corner: corner)
          .buildContour(size, null);
      final cap = c.outerCorners.first;
      final border = c.regions(backgroundMerge: false).regions.single.$2;
      closePoint(cap.start, start);
      if (corner is BevelCorner) {
        final end = tip - Offset(8 / math.sqrt2, 8 / math.sqrt2);
        closePoint(cap.end, end);
        closePoint(cap.pointAt(.5), (start + end) / 2);
      } else {
        closePoint(cap.end, const Offset(-38, 100));
        closePoint(cap.center!, const Offset(-38, 108));
        expect(cap.circleRadius, closeTo(8, .001));
        closePoint(cap.pointAt(.5),
            const Offset(-38, 108) + Offset(8 / math.sqrt2, -8 / math.sqrt2));
      }
      final p = cap.pointAt(.5);
      expect(border.contains(p + const Offset(.2, 0)), isTrue);
      expect(border.contains(p - const Offset(.2, 0)), isFalse);
    }
  });

  for (final explicit in [false, true]) {
    test(
        'a reversal morphs between live offset contacts (explicit end: $explicit)',
        () {
      const bevel = BevelCorner(), inverse = InverseRoundedCorner();
      const a = _Slit(
          AnyBorder(corners: bevel, sides: AnySide(width: 8, align: -.5)));
      final b = _Slit(AnyBorder(
          corners: explicit ? bevel : inverse,
          innerCorners: explicit ? inverse : null,
          sides: const AnySide(width: 20, align: .5)));
      final tween = AnyDecorationTween(begin: a, end: b);
      for (final t in [0.0, .25, .4999, .5, .5001, .8, 1.0]) {
        final c = tween.lerp(t).buildContour(size, null);
        final d = (8 + 12 * t) * (1.5 - t) / 2;
        final cap = c.innerCorners[2];
        closePoint(cap.start, Offset(100 - d, 60));
        closePoint(cap.end, Offset(100 + d, 60));
        closePoint(cap.pointAt(.5), Offset(100, 60 - d * t));
      }
      const end = _Slit(AnyBorder(
          corners: RoundedCorner(), sides: AnySide(width: 10, align: 0)));
      final retarget = AnyDecorationTween(begin: tween.lerp(.3), end: end);
      const u = .4;
      final c = retarget.lerp(u).buildContour(size, null);
      final d = c.sideInsideOffset[2];
      closePoint(c.innerCorners[2].pointAt(.5),
          Offset(100, 60 + d * (u - .3 * (1 - u))));
    });
  }

  for (final (name, alignment) in [
    ('inside', AnySide.alignInside),
    ('middle', AnySide.alignCenter),
    ('outside', AnySide.alignOutside)
  ]) {
    test('tab $name wraps the tips and trims the inset at the baseline', () {
      final c = tabWithBorder(alignment).buildContour(size, null);
      final outer = c.pathFor(AnyShapeBase.outerBorder);
      final inner = c.pathFor(AnyShapeBase.innerBorder);
      final border = c.regions(backgroundMerge: false).regions.single.$2;
      final inset = 4 * (1 - alignment), outset = 4 * (1 + alignment);
      expect(outer.getBounds(),
          Rect.fromLTRB(-30 - outset, -outset, 230 + outset, 100 + outset));
      expect(inner.getBounds().top, closeTo(inset, .001));
      expect(inner.getBounds().bottom, closeTo(100 - inset, .001));
      for (final (i, tip, sign) in [(0, -30.0, -1.0), (5, 230.0, 1.0)]) {
        closePoint(c.zeroCorners[i].start, Offset(tip, 100));
        closePoint(c.zeroCorners[i].end, Offset(tip, 100));
        if (outset > 0) {
          final cap = c.outerCorners[i];
          closePoint(cap.center!, Offset(tip, 100));
          for (final angle in [-1.1, -.6, 0.0, .6, 1.1]) {
            final ray = Offset(sign * math.cos(angle), math.sin(angle));
            final contact = Offset(tip, 100) + ray * outset;
            expect(border.contains(contact - ray * .1), isTrue);
            expect(outer.contains(contact + ray * .1), isFalse);
          }
        }
        // The inset reflex flank has radius 30 + inset about (tip, 70).
        // Its intersection with a horizontal scanline locates the inner foot.
        final y = 100 - inset - .25;
        final dx = math.sqrt(math.pow(30 + inset, 2) - math.pow(y - 70, 2));
        final x = tip - sign * dx;
        expect(inner.contains(Offset(x + sign * .15, y)), isFalse);
        expect(inner.contains(Offset(x - sign * .15, y)), isTrue);
      }
    });
  }

  for (final style in [
    const RoundedCorner(radius: 30),
    const BevelCorner(radius: 30),
    const InverseRoundedCorner(radius: 30)
  ]) {
    test(
        '${style.runtimeType} reversing feet partition side paints and discard folded inner loops',
        () {
      for (final align in [-1.0, 0.0, 1.0]) {
        for (final explicit in [false, true]) {
          final side = AnySide(width: 8, align: align, color: teal);
          final tab = AnyTabDecoration(
              border: AnyBoxBorder(
            sides: side,
            bottom: side.copyWith(color: blue),
            corners: style,
            innerCorners: explicit ? style.copyWith(p: 26, n: 26) : null,
            outerCorners: explicit ? style.copyWith(p: 32, n: 32) : null,
          ));
          final c = tab.buildContour(size, null),
              outer = c.pathFor(AnyShapeBase.outerBorder),
              inner = c.pathFor(AnyShapeBase.innerBorder),
              paints = c.regions(backgroundMerge: false).regions;
          expect(
              inner.getBounds().bottom, closeTo(100 - 4 * (1 - align), .001));
          for (var x = -39.3143; x < 240; x += 2.37) {
            for (var y = 62.27; y < 110; y += 1.53) {
              final p = Offset(x, y);
              expect(paints.where((r) => r.$2.contains(p)).length,
                  outer.contains(p) && !inner.contains(p) ? 1 : 0,
                  reason: 'align=$align explicit=$explicit point=$p');
            }
          }
        }
      }
    });
  }
}
