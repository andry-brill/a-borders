import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:any_borders/any_borders.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

// Exercise the same decorations shown in the example gallery.
// ignore: avoid_relative_lib_imports
import '../example/lib/main.dart' as gallery;
// ignore: avoid_relative_lib_imports
import '../example/lib/alignment_figures.dart' show GemDecoration;
import 'corner_matrix_test.dart' show contour;

const size = Size(200, 100);

AnyDecoration example(String title, {bool end = false}) {
  final item = gallery
      .examples()
      .whereType<gallery.E>()
      .singleWhere((e) => e.title == title);
  return end ? item.end : item.begin;
}

void near(Offset a, Offset b, {double tolerance = .001}) =>
    expect((a - b).distance, lessThan(tolerance));

void expectTangentJoin(List<AnyResolvedCorner> band, int i) {
  final c = band[i], n = band.length;
  final incoming = c.start - band[(i - 1) % n].end;
  final outgoing = band[(i + 1) % n].start - c.end;
  expect(c.segments.any((s) => !s.isLine), isTrue);
  near(c.tangentAt(0), incoming / incoming.distance);
  near(c.tangentAt(1), outgoing / outgoing.distance);
}

Future<void> golden(String name, AnyDecoration decoration, Size layout,
    Offset origin, Size viewport) async {
  const dpr = 2.0;
  final recorder = ui.PictureRecorder(), canvas = Canvas(recorder)..scale(dpr);
  canvas.drawColor(const Color(0xfff4f9fb), BlendMode.src);
  final painter = decoration.createBoxPainter();
  painter.paint(
      canvas,
      origin,
      ImageConfiguration(
          size: layout,
          devicePixelRatio: dpr,
          textDirection: TextDirection.ltr));
  painter.dispose();
  final picture = recorder.endRecording();
  final image = await picture.toImage(
      (viewport.width * dpr).round(), (viewport.height * dpr).round());
  picture.dispose();
  try {
    await expectLater(image, matchesGoldenFile('goldens/$name.png'));
  } finally {
    image.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('crown band stays connected through both rounded changes of slope', () {
    final c = example('Crown', end: true).buildContour(size, null);
    for (final (i, x) in [(6, 150.0), (7, 50.0)]) {
      expect(c.frames[i].parallel, isTrue);
      near(c.outerCorners[i].frame.vertex, Offset(x, 110));
      near(c.innerCorners[i].frame.vertex, Offset(x, 90));
      for (final band in [c.outerCorners, c.innerCorners]) {
        expectTangentJoin(band, i);
        expect(band[i].circleRadius, 140);
      }
    }
    final paints = c.regions(backgroundMerge: false).regions;
    for (var x = 1.37; x < 200; x += .73) {
      final middle = 100 + math.max(0, (x - 100).abs() - 50) * .15;
      for (final dy in [-7.0, 0.0, 7.0]) {
        expect(paints.where((r) => r.$2.contains(Offset(x, middle + dy))),
            hasLength(1),
            reason: 'crown ($x, ${middle + dy})');
      }
    }
  });

  for (final (name, layout, indices) in [
    ('Ticket', size, [1, 2, 8, 9]),
    ('Cut gem', const Size(152, 100), [3, 4, 6, 7])
  ]) {
    test('$name animates its straight-through joins from rounded to bevel', () {
      final tween = AnyDecorationTween(
          begin: example(name), end: example(name, end: true));
      for (final t in [0.0, .25, .5, .75, 1.0]) {
        final c = tween.lerp(t).buildContour(layout, null);
        final paints = c.regions(backgroundMerge: false).regions;
        for (final i in indices) {
          expect(c.frames[i].parallel, isTrue);
          expect(c.frames[i].backtracking, isFalse);
          for (final band in [c.outerCorners, c.innerCorners]) {
            final join = band[i];
            if (t == 0) expectTangentJoin(band, i);
            if (t == 1) {
              expect(join.source, isA<BevelCorner>());
              expect(join.segments.single.isLine, isTrue);
              expect((join.end - join.start).distance, greaterThan(1));
            }
          }
          for (final u in [.2, .8]) {
            final p = Offset.lerp(c.outerCorners[i].pointAt(u),
                c.innerCorners[i].pointAt(u), .5)!;
            expect(paints.where((r) => r.$2.contains(p)), hasLength(1),
                reason: '$name join $i at t=$t, u=$u');
          }
          if (name == 'Cut gem') {
            final widths = [c.sides[i - 1].width, c.sides[i].width];
            expect(widths, unorderedEquals([12 - 6 * t, 9 + 15 * t]));
            expect([c.sides[i - 1].align, c.sides[i].align],
                unorderedEquals([AnySide.alignInside, AnySide.alignOutside]));
          }
          near(c.zeroCorners[i].start, c.frames[i].vertex);
          near(c.zeroCorners[i].end, c.frames[i].vertex);
        }
      }
      for (final (lo, hi) in [(0.0, .0001), (.4999, .5001), (.9999, 1.0)]) {
        final a = tween.lerp(lo).buildContour(layout, null);
        final b = tween.lerp(hi).buildContour(layout, null);
        for (final (first, second) in [
          (a.outerCorners, b.outerCorners),
          (a.innerCorners, b.innerCorners)
        ]) {
          for (final i in indices) {
            for (final u in [0.0, .5, 1.0]) {
              near(first[i].pointAt(u), second[i].pointAt(u), tolerance: .05);
            }
          }
        }
      }
    });

    test('$name background covers the interior at every sampled frame', () {
      final tween = AnyDecorationTween(
          begin: example(name), end: example(name, end: true));
      for (final t in [0.0, .25, .5, .75, 1.0]) {
        final c = tween.lerp(t).buildContour(layout, TextDirection.ltr);
        final inner = c.pathFor(AnyShapeBase.innerBorder);
        final fill = c.regions(backgroundMerge: true).background!.$2;
        final bounds = inner.getBounds();
        for (var y = bounds.top + .37; y < bounds.bottom; y++) {
          for (var x = bounds.left + .23; x < bounds.right; x++) {
            final p = Offset(x, y);
            if (inner.contains(p) && !fill.contains(p)) {
              fail('Uncovered $name interior at $p, t=$t');
            }
          }
        }
      }
    });
  }

  test('infinite alignment fillets fit short runs and preserve zero radii', () {
    final points = example('Ticket').points(Offset.zero & size, null);
    final joins = {1, 2, 8, 9};
    for (final radius in [0.0, double.infinity]) {
      final c = contour([
        for (final (i, p) in points.indexed)
          AnyPoint(
              point: p.point,
              side: p.side,
              shape:
                  joins.contains(i) ? RoundedCorner(radius: radius) : p.shape)
      ]);
      for (final band in [c.outerCorners, c.innerCorners]) {
        for (final i in joins) {
          if (radius == 0) {
            near(band[i].start, band[i].end);
          } else {
            expect(band[i].circleRadius!, greaterThan(0));
            expect(band[i].circleRadius!.isFinite, isTrue);
          }
        }
        for (var i = 0; i < c.count; i++) {
          final edge = band[(i + 1) % c.count].start - band[i].end;
          final direction = band[i].frame.nextRay;
          expect(edge.dx * direction.dx + edge.dy * direction.dy,
              greaterThanOrEqualTo(-1e-8));
        }
      }
    }
  });

  for (final (name, alignment) in [
    ('inside', AnySide.alignInside),
    ('middle', AnySide.alignCenter),
    ('outside', AnySide.alignOutside)
  ]) {
    test(
        'golden tab with $name border',
        () => golden('tab_$name', gallery.borderedTab(alignment), size,
            const Offset(60, 32), const Size(320, 164)));
    for (final (style, corner) in [
      ('bevel', const BevelCorner(radius: 30)),
      ('inverse_rounded', const InverseRoundedCorner(radius: 30)),
    ]) {
      test(
          'golden $style tab with $name border',
          () => golden(
              'tab_${style}_$name',
              gallery.borderedTab(alignment, corners: corner),
              size,
              const Offset(60, 32),
              const Size(320, 164)));
    }
  }

  test(
      'golden rounded crown',
      () => golden('rounded_crown', example('Crown', end: true), size,
          const Offset(50, 94), const Size(300, 238)));
  test(
      'golden ticket',
      () => golden('alignment_ticket', example('Ticket'), size,
          const Offset(40, 32), const Size(280, 164)));
  test(
      'golden beveled ticket',
      () => golden('alignment_ticket_expanded', example('Ticket', end: true),
          size, const Offset(40, 32), const Size(280, 164)));
  test(
      'golden cut gem',
      () => golden('alignment_gem', example('Cut gem'), const Size(152, 110),
          const Offset(36, 32), const Size(224, 174)));

  final gem = gallery
      .examples()
      .whereType<gallery.E>()
      .singleWhere((e) => e.title == 'Cut gem');
  final gemLayout = gallery.constraints.loosen().constrain(gem.endSize);
  // Keep the rounded endpoint that originally exposed gaps at the shoulders
  // and tip, alongside the current beveled gallery endpoint.
  const roundedGem = GemDecoration(
      border: AnyBorder(
          corners: RoundedCorner(radius: 22),
          outerCorners: RoundedCorner(radius: 28),
          innerCorners: RoundedCorner(radius: 10)));
  test(
      'golden rounded gem with independently shaped borders',
      () => golden('alignment_gem_rounded_expanded', roundedGem, gemLayout,
          const Offset(36, 32), const Size(224, 164)));
  test(
      'golden expanded cut gem at gallery size',
      () => golden('alignment_gem_expanded', gem.end, gemLayout,
          const Offset(36, 32), const Size(224, 164)));
}
