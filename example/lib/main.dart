import 'dart:math' as math;

import 'package:any_borders/any_borders.dart';
import 'package:any_borders/extras/any_tab_decoration.dart';

import 'package:flutter/material.dart';
import 'alignment_figures.dart';
import 'corner_inspector.dart';
import 'custom_corner.dart';
import 'example_animation.dart';
import 'repeated_borders.dart';

List<Widget> examples() {
  const box = [
    H('AnyBoxDecoration'),
    E(
      title: 'Any align/width\nLTRB(in:center:out:center)',
      begin: AnyBoxDecoration(
          border: AnyBoxBorder(
              left: AnySide(color: greenD, width: 10, align: AnySide.alignInside),
              top: AnySide(color: greenD, width: 20, align: AnySide.alignCenter),
              right: AnySide(color: greenD, width: 30, align: AnySide.alignOutside),
              bottom: AnySide(color: greenD, width: 40, align: AnySide.alignCenter),
              outerCorners: RoundedCorner(radius: 10),
              innerCorners: RoundedCorner(radius: 10)),
          background: AnyBackground(color: greenL)),
      end: AnyBoxDecoration(
          border: AnyBoxBorder(
              left: AnySide(color: greenD, width: 40, align: AnySide.alignOutside),
              top: AnySide(color: greenD, width: 30, align: AnySide.alignInside),
              right: AnySide(color: greenD, width: 20, align: AnySide.alignCenter),
              bottom: AnySide(color: greenD, width: 10, align: AnySide.alignOutside),
              outerCorners: RoundedCorner(radius: 10),
              innerCorners: RoundedCorner(radius: 10)),
          background: AnyBackground(color: greenL)),
    ),
    E(
      title: 'No horizontal',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            vertical: AnySide(color: greenD, width: 30, align: AnySide.alignOutside),
            horizontal: AnySide(color: greenL, align: AnySide.alignInside),
            outerCorners: RoundedCorner(radius: 30),
            innerCorners: RoundedCorner(radius: 30)),
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
            vertical: AnySide(color: greenD, width: 10, align: AnySide.alignOutside),
            horizontal: AnySide(color: greenL, align: AnySide.alignInside),
            corners: RoundedCorner(radius: 20),
            innerCorners: RoundedCorner(radius: 20)),
      ),
    ),
    E(
      title: 'Any corner',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            vertical: AnySide(color: greenD, width: 20, align: AnySide.alignOutside),
            horizontal: AnySide(color: greenL, width: 20, align: AnySide.alignInside),
            topLeft: RoundedCorner(radius: 2),
            outerTopLeft: RoundedCorner(radius: 2),
            innerTopLeft: BevelCorner(radius: 30),
            topRight: InverseRoundedCorner(radius: 20),
            outerTopRight: InverseRoundedCorner(radius: 20),
            innerTopRight: BevelCorner(radius: 10),
            bottomRight: BevelCorner(radius: 20),
            outerBottomRight: BevelCorner(radius: 20),
            innerBottomRight: RoundedCorner(radius: 40),
            bottomLeft: InverseRoundedCorner(radius: 20),
            outerBottomLeft: InverseRoundedCorner(radius: 20),
            innerBottomLeft: RoundedCorner(radius: 2)),
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
            vertical: AnySide(color: greenD, width: 25, align: AnySide.alignOutside),
            horizontal: AnySide(color: greenL, width: 25, align: AnySide.alignOutside),
            topLeft: RoundedCorner(radius: 2),
            outerTopLeft: RoundedCorner(radius: 2),
            innerTopLeft: BevelCorner(radius: 30),
            topRight: InverseRoundedCorner(radius: 20),
            outerTopRight: InverseRoundedCorner(radius: 20),
            innerTopRight: BevelCorner(radius: 30),
            bottomRight: BevelCorner(radius: 20),
            outerBottomRight: BevelCorner(radius: 20),
            innerBottomRight: RoundedCorner(radius: 40),
            bottomLeft: InverseRoundedCorner(radius: 20),
            outerBottomLeft: InverseRoundedCorner(radius: 20),
            innerBottomLeft: RoundedCorner(radius: 40)),
      ),
    ),
    E(
      title: 'Back+T+B',
      begin: AnyBoxDecoration(
          border: AnyBoxBorder(
              left: AnySide(color: greenD, width: 30, align: AnySide.alignInside),
              top: AnySide(color: greenL, width: 20, align: AnySide.alignOutside),
              right: AnySide(color: greenD, width: 30, align: AnySide.alignInside),
              bottom: AnySide(color: greenL, width: 20, align: AnySide.alignOutside),
              corners: RoundedCorner(radius: 50),
              outerCorners: RoundedCorner(radius: 50),
              innerTopLeft: RoundedCorner.elliptical(p: 20, n: 30),
              innerTopRight: RoundedCorner.elliptical(p: 30, n: 20),
              innerBottomRight: RoundedCorner.elliptical(p: 20, n: 30),
              innerBottomLeft: RoundedCorner.elliptical(p: 30, n: 20)),
          background: AnyBackground(color: greenL, shapeBase: AnyShapeBase.outerBorder)),
      end: AnyBoxDecoration(
          border: AnyBoxBorder(
              left:
                  AnySide(color: greenD, width: 5, align: AnySide.alignOutside),
              top:
                  AnySide(color: greenL, width: 40, align: AnySide.alignInside),
              right:
                  AnySide(color: greenD, width: 5, align: AnySide.alignOutside),
              bottom:
                  AnySide(color: greenL, width: 40, align: AnySide.alignInside),
              corners: RoundedCorner(radius: 20),
              outerCorners: RoundedCorner(radius: 20),
              innerCorners: RoundedCorner()),
          background: AnyBackground(
              color: greenL, shapeBase: AnyShapeBase.outerBorder)),
    ),
    E(
      title: 'Gradient steps',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(
                gradient: gradientBG, width: 5, align: AnySide.alignCenter),
            profiles: AnyBoxBorderProfiles(
              vertical: AnyStepsProfile(
                count: 3,
                depth: 16,
                startClearance: 12,
                endClearance: 12,
              ),
            ),
            corners: RoundedCorner(radius: 10)),
        background: AnyBackground(gradient: gradientBGL),
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(
                gradient: gradientBGL, width: 5, align: AnySide.alignOutside),
            profiles: AnyBoxBorderProfiles(
              vertical: AnyStepsProfile(
                count: 3,
                depth: 24,
                startClearance: 12,
                endClearance: 12,
                corners: RoundedCorner.infinity(),
              ),
            ),
            corners: RoundedCorner(radius: 10)),
        background: AnyBackground(gradient: gradientBG),
      ),
    ),
    E(
      title: 'Gradient zigzag',
      begin: AnyBoxDecoration(
          border: AnyBoxBorder(
              horizontal: AnySide(
                  gradient: gradientBG, width: 5, align: AnySide.alignCenter),
              vertical: AnySide(
                  gradient: gradientBGL, width: 8, align: AnySide.alignCenter),
              profiles: AnyBoxBorderProfiles(
                horizontal: AnyZigZagProfile(
                  count: 4,
                  depth: 12,
                  startClearance: 16,
                  endClearance: 16,
                ),
              ),
              corners: BevelCorner(radius: 10))),
      end: AnyBoxDecoration(
          border: AnyBoxBorder(
              left: AnySide(
                  gradient: gradientBGL,
                  width: 8,
                  align: AnySide.alignOutside),
              right: AnySide(
                  gradient: gradientBGL,
                  width: 8,
                  align: AnySide.alignOutside),
              top: AnySide(
                  gradient: gradientBG, width: 5, align: AnySide.alignCenter),
              bottom: AnySide(
                  gradient: gradientBG, width: 5, align: AnySide.alignCenter),
              profiles: AnyBoxBorderProfiles(
                horizontal: AnyZigZagProfile(
                  count: 4,
                  depth: 20,
                  startClearance: 16,
                  endClearance: 16,
                  corners: RoundedCorner.infinity(),
                ),
              ),
              corners: RoundedCorner(radius: 10))),
    ),
    E(
      title: 'Images',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(
                image: marbleBlue, width: 20, align: AnySide.alignOutside),
            shape: AnyBoxShape.circle),
        background: AnyBackground(image: marbleGreen),
      ),
      end: AnyBoxDecoration(
          border: AnyBoxBorder(
              sides: AnySide(
                  image: marbleBlue, width: 20, align: AnySide.alignOutside),
              corners: BevelCorner(radius: double.infinity)),
          background: AnyBackground(image: marbleGreen)),
    ),
      E(
        title: 'Multi',
        begin: AnyBoxDecoration.multi(
          offset: 20,
            borders: [
          AnyBoxBorder(
              corners: InverseRoundedCorner(radius: 20),
              sides: AnySide(width: 20, align: AnySide.alignInside, color: greenD)),
          AnyBoxBorder(
              corners: InverseRoundedCorner(radius: 20),
              sides: AnySide(width: 10, align: AnySide.alignInside, color: greenL)),
        ]),
        end: AnyBoxDecoration.multi(borders: [
          AnyBoxBorder(
              corners: InverseRoundedCorner(radius: 28),
              sides: AnySide(width: 30, align: AnySide.alignOutside, color: greenD)),
          AnyBoxBorder(
              corners: InverseRoundedCorner(radius: 28),
              sides: AnySide(width: 15, align: AnySide.alignOutside, color: greenL)),
        ]),
      ),
  ];

  final shadows = [
    H('Shadows'),
    const E(
      title: 'Bounded waves',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
          sides: AnySide(color: greenD, width: 5, align: AnySide.alignInside),
          corners: RoundedCorner(radius: 16),
          profiles: AnyBoxBorderProfiles(
            horizontal: AnyZigZagProfile(
              fitToBounds: true,
              corners: RoundedCorner.infinity(),
              count: 7,
              depth: 3,
              startClearance: 16,
              endClearance: 16,
            ),
            vertical: AnyZigZagProfile(
              fitToBounds: true,
              corners: RoundedCorner.infinity(),
              count: 3,
              depth: 3,
              startClearance: 16,
              endClearance: 16,
            ),
          ),
        ),
        background: AnyBackground(color: Color(0xFFFFFFFF)),
        shadows: [
          AnyShadow(color: Color(0x553C716B), blurRadius: 4, offset: Offset(0, 3)),
        ],
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
          sides: AnySide(color: greenD, width: 2, align: AnySide.alignInside),
          corners: RoundedCorner(radius: 16),
          profiles: AnyBoxBorderProfiles(
            horizontal: AnyZigZagProfile(
              fitToBounds: true,
              corners: RoundedCorner.infinity(),
              count: 7,
              depth: 5,
              startClearance: 16,
              endClearance: 16,
            ),
            vertical: AnyZigZagProfile(
              fitToBounds: true,
              corners: RoundedCorner.infinity(),
              count: 3,
              depth: 5,
              startClearance: 16,
              endClearance: 16,
            ),
          ),
        ),
        background: AnyBackground(color: Color(0xFFFFFFFF)),
        shadows: [
          AnyShadow(color: Color(0x553C716B), blurRadius: 10, offset: Offset(8, 8)),
        ],
      ),
    ),
    // Replace the plain normal-shadow sample; keep the other shadow styles.
    ...buildShadows(
        blurRadius: 10, colors: [greenL], images: [], profileAxes: true).skip(1),
    ...buildShadows(
        blurRadius: 10,
        colors: [],
        images: [marbleBlue],
        spreadRadius: Offset(40, 40),
        corners: BevelCorner(radius: 30)),
  ];

  final custom = [
    const H('Custom'),
    E(
      title: 'Tab',
      begin: borderedTab(AnySide.alignInside),
      end: borderedTab(AnySide.alignOutside),
    ),
    const E(
      title: 'Crown',
      begin: CrownDecoration(
        type: CrownType.flat,
        border: AnyBorder(
            corners: BevelCorner(radius: 20),
            outerCorners: BevelCorner(radius: 20),
            innerCorners: BevelCorner(radius: 8)),
      ),
      end: CrownDecoration(
        type: CrownType.spike,
        bandCorner: RoundedCorner(radius: 140),
        border: AnyBorder(
            corners: RoundedCorner(radius: 20),
            outerCorners: RoundedCorner(radius: 20),
            innerCorners: RoundedCorner(radius: 8)),
      ),
    ),
    const E(
      title: 'NotchCorner',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
          sides: AnySide(color: greenD, width: 10, align: AnySide.alignInside),
          corners: NotchCorner(p: 40, n: 40, bend: 0.2),
        ),
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
          sides: AnySide(color: greenD, width: 12, align: AnySide.alignInside),
          corners: NotchCorner(p: 30, n: 30, bend: 0.4),
        ),
      ),
    ),
    const E(
      title: 'Circle\noffsets',
      beginSize: Size(100, 50),
      endSize: Size(50, 100),
      showLayoutBounds: true,
      begin: AnyBoxDecoration(
        background: AnyBackground(color: greenL),
        border: AnyBoxBorder(
          shape: AnyBoxShape.circle,
          top: AnySide(offset: 25),
          bottom: AnySide(offset: 25),
        ),
      ),
      end: AnyBoxDecoration(
        background: AnyBackground(color: blueL),
        border: AnyBoxBorder(
          shape: AnyBoxShape.circle,
          left: AnySide(offset: 25),
          right: AnySide(offset: 25),
        ),
      ),
    ),
    const E(
      title: 'Ticket',
      begin: TicketDecoration(),
      end: TicketDecoration(
        border: AnyBorder(
          corners: BevelCorner(radius: 20),
          outerCorners: BevelCorner(radius: 20),
          innerCorners: BevelCorner(radius: 10),
        ),
      ),
    ),
    const E(
      title: 'Cut gem',
      beginSize: Size(152, 110),
      endSize: Size(152, 110),
      begin: GemDecoration(),
      end: GemDecoration(
        rimWidth: 6,
        facetWidth: 24,
        border: AnyBorder(
          corners: BevelCorner(radius: 18),
          outerCorners: BevelCorner(radius: 18),
          innerCorners: BevelCorner(radius: 14),
        ),
      ),
    ),
  ];

  return [
    ...box,
    ...shadows,
    ...custom,
    const H('Reusable renderer'),
    const RepeatedBordersExample(),
  ];
}

List<E> buildShadows(
    {required List<Color> colors,
    required List<DecorationImage> images,
    double blurRadius = 3.0,
    Offset spreadRadius = const Offset(20, 20),
    Offset shadowOffset = const Offset(15, 15),
    bool profileAxes = false,
    AnyCorner corners = const RoundedCorner(radius: 40)}) {
  final beginColor = colors.firstOrNull;
  final endColor = colors.lastOrNull;

  final beginImage = images.firstOrNull;
  final endImage = images.lastOrNull;

  AnyBoxBorderProfiles axisProfiles(Axis axis, double depth) {
    if (!profileAxes) return const AnyBoxBorderProfiles();
    final profile = AnyZigZagProfile(
      count: axis == Axis.horizontal ? 7 : 3,
      depth: depth,
      fitToBounds: true,
      corners: const RoundedCorner.infinity(),
      startClearance: 16,
      endClearance: 16,
    );
    return AnyBoxBorderProfiles(
      horizontal: axis == Axis.horizontal ? profile : null,
      vertical: axis == Axis.vertical ? profile : null,
    );
  }
  final axisCorners = profileAxes ? const RoundedCorner(radius: 16) : corners;

  return [
    E(
      title: 'Normal',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 5, align: AnySide.alignCenter),
            corners: corners),
        shadows: [
          AnyShadow(
            color: beginColor,
            image: beginImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius,
          )
        ],
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 2, align: AnySide.alignCenter),
            corners: corners),
        shadows: [
          AnyShadow(
            color: endColor,
            image: endImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius * 2,
            offset: shadowOffset,
          )
        ],
      ),
    ),
    E(
      title: profileAxes ? 'Inner\nhorizontal waves' : 'Inner',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 5, align: AnySide.alignCenter),
            corners: axisCorners,
            profiles: axisProfiles(Axis.horizontal, 3)),
        shadows: [
          AnyShadow(
            style: BlurStyle.inner,
            color: beginColor,
            image: beginImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius,
          )
        ],
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 2, align: AnySide.alignCenter),
            corners: axisCorners,
            profiles: axisProfiles(Axis.horizontal, 5)),
        shadows: [
          AnyShadow(
            style: BlurStyle.inner,
            color: endColor,
            image: endImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius * 2,
            offset: shadowOffset,
          )
        ],
      ),
    ),
    E(
      title: profileAxes ? 'Outer\nvertical waves' : 'Outer',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 5, align: AnySide.alignCenter),
            corners: axisCorners,
            profiles: axisProfiles(Axis.vertical, 3)),
        shadows: [
          AnyShadow(
            style: BlurStyle.outer,
            color: beginColor,
            image: beginImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius,
          )
        ],
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 2, align: AnySide.alignCenter),
            corners: axisCorners,
            profiles: axisProfiles(Axis.vertical, 5)),
        shadows: [
          AnyShadow(
            style: BlurStyle.outer,
            color: endColor,
            image: endImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius * 2,
            offset: shadowOffset,
          )
        ],
      ),
    ),
    E(
      title: 'Solid',
      begin: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 5, align: AnySide.alignCenter),
            corners: corners),
        shadows: [
          AnyShadow(
            style: BlurStyle.solid,
            color: beginColor,
            image: beginImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius,
          )
        ],
      ),
      end: AnyBoxDecoration(
        border: AnyBoxBorder(
            sides: AnySide(color: greenD, width: 2, align: AnySide.alignCenter),
            corners: corners),
        shadows: [
          AnyShadow(
            style: BlurStyle.solid,
            color: endColor,
            image: endImage,
            spreadRadius: spreadRadius,
            blurRadius: blurRadius * 2,
            offset: shadowOffset,
          )
        ],
      ),
    ),
  ];
}

enum CrownType {
  flat(0, 0.5, greenL, greenD),
  spike(-0.5, 0.25, blueL, blueD);

  final double mainDy, subDy;
  final Color light, dark;

  const CrownType(this.mainDy, this.subDy, this.light, this.dark);
}

AnyTabDecoration borderedTab(double alignment,
        {AnyCorner corners = const RoundedCorner(radius: 30)}) =>
    AnyTabDecoration(
        background: const AnyBackground(color: greenL),
        border: AnyBoxBorder(
            corners: corners,
            sides: AnySide(width: 8, align: alignment, color: greenD)));

class CrownDecoration extends AnyDecoration {
  final CrownType type;
  final AnyCorner? bandCorner;

  const CrownDecoration({
    super.background,
    super.border,
    super.offset,
    required this.type,
    this.bandCorner,
  });

  @override
  bool operator ==(Object other) {
    return other is CrownDecoration &&
        other.type == type &&
        other.bandCorner == bandCorner &&
        super == other;
  }

  @override
  int get hashCode => Object.hash(super.hashCode, type, bandCorner);

  @override
  List<AnyPoint> buildPoints(
      Rect bounds, TextDirection? textDirection, AnyBorder border,
      List<double> sideOffsets) {
    final sideOffset = sideOffsets.single;
    final w4 = bounds.width / 4.0;
    final w2 = bounds.width / 2.0;

    final outer = AnySide(
      offset: sideOffset,
      width: 20,
      align: AnySide.alignOutside,
      color: type.light,
    );
    final inner = AnySide(
      offset: sideOffset,
      width: 20,
      align: AnySide.alignInside,
      color: type.dark,
    );

    final subLx = bounds.left + w4;
    final subRx = bounds.right - w4;

    final vertices = [
      bounds.topLeft,
      Offset(subLx, bounds.top + bounds.height * type.subDy),
      Offset(bounds.left + w2, bounds.top + bounds.height * type.mainDy),
      Offset(subRx, bounds.top + bounds.height * type.subDy),
      bounds.topRight,
      bounds.bottomRight,
      Offset(subRx, bounds.bottom),
      Offset(subLx, bounds.bottom),
      bounds.bottomLeft,
    ];
    final sideSettings = [
      inner,
      outer,
      outer,
      inner,
      outer,
      outer,
      inner,
      outer,
      outer
    ];
    return List.generate(vertices.length, (i) {
      // This showcase authors both boundaries. Its valley, tip and lower
      // corners are distinct design choices, independent of the shape band.
      final AnyCorner innerCorner;
      if ((i == 0 || i == 4) && type == CrownType.flat) {
        innerCorner =
            (border.innerCorners ?? border.corners).copyWith(p: 0, n: 0);
      } else if (i == 1 || i == 3) {
        innerCorner = type == CrownType.flat
            ? BevelCorner(radius: 20 * (3 - math.sqrt(2)))
            : const RoundedCorner(radius: 40);
      } else {
        innerCorner = border.innerCorners ?? border.corners;
      }
      AnyCorner contacts(AnyCorner corner) {
        // The original drawing specified perpendicular corner dimensions.
        // Translate those authored dimensions into 2.0 ray-based parameters
        // to preserve its contact positions, including at non-right angles.
        final u = vertices[(i - 1) % vertices.length] - vertices[i];
        final v = vertices[(i + 1) % vertices.length] - vertices[i];
        final denominator = u.distance * v.distance;
        final sine = (u.dx * v.dy - u.dy * v.dx).abs() / denominator;
        final cosine = (u.dx * v.dx + u.dy * v.dy) / denominator;
        if (sine < 1e-9) {
          // The flat drawing has sharp band joints. The spiked crown uses a
          // broad fillet across each shallow change of slope at its base.
          return bandCorner ??
              (type == CrownType.flat ? corner.copyWith(p: 0, n: 0) : corner);
        }
        final factor = corner is RoundedCorner ? 1 / (1 + cosine) : 1 / sine;
        return corner * factor;
      }

      return point(vertices[i],
          border: border,
          side: sideSettings[i],
          outer: contacts(border.outerCorners ?? border.corners),
          inner: contacts(innerCorner));
    });
  }
}

const greenL = Color(0xFF85AEA8);
const greenD = Color(0xFF2E685F);
const blueL = Color(0xFFC1F1FD);
const blueD = Color(0xFF57B7CF);

const alpha33 = Color(0xAA57B7CF);
const alpha99 = Color(0x882E685F);

const gradientBG = LinearGradient(colors: [greenL, greenD]);
const gradientBGL = LinearGradient(
    colors: [blueL, blueD],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter);

const marbleBlue = const DecorationImage(
  image: AssetImage('images/marble-blue.jpg'),
  fit: BoxFit.cover,
  repeat: ImageRepeat.repeat,
);

const marbleGreen = const DecorationImage(
  image: AssetImage('images/marble-green.jpg'),
  fit: BoxFit.cover,
  repeat: ImageRepeat.repeat,
);

const double w = 200, h = 100;
const constraints = BoxConstraints.tightFor(width: w, height: h);
const double spacing = 100;
const rowLimit = 4;

const duration = ExampleAnimationRow.duration;
const curve = ExampleAnimationRow.curve;

const titleStyle = TextStyle(color: alpha99);
const headerStyle =
    TextStyle(color: alpha99, fontSize: 24, fontWeight: FontWeight.w600);

class H extends StatelessWidget {
  final String title;
  const H(this.title);

  @override
  Widget build(BuildContext context) =>
      Semantics(header: true, child: Text(title, style: headerStyle));
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Any Border Examples',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: blueD),
        useMaterial3: true,
      ),
      home: const _ExamplePage(),
    );
  }
}

class _ExamplePage extends StatelessWidget {
  const _ExamplePage();

  static final _rows = _groupExamples();
  static const _rowGap = spacing * .75;

  static List<({H? heading, Widget content})> _groupExamples() {
    final rows = <({H? heading, Widget content})>[];
    H? heading;
    var tiles = <Widget>[];

    void addRow(Widget content) {
      rows.add((heading: heading, content: content));
      heading = null;
    }

    void flush() {
      if (tiles.isEmpty) return;
      addRow(Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: spacing,
        children: tiles,
      ));
      tiles = [];
    }

    for (final e in examples()) {
      if (e is H) {
        flush();
        heading = e;
      } else if (e is RepeatedBordersExample) {
        flush();
        addRow(e);
      } else {
        tiles.add(e);
        if (tiles.length == rowLimit) flush();
      }
    }
    flush();
    return rows;
  }

  static Widget _center(Widget child) => Center(
        child: SizedBox(
          width: rowLimit * w + (rowLimit - 1) * spacing,
          child: child,
        ),
      );

  Widget _buildRow(BuildContext context, int index) {
    final row = _rows[index], heading = row.heading;
    final last = index == _rows.length - 1;
    final endsSection = last || _rows[index + 1].heading != null;
    // Adjacent rows meet halfway through their existing visual gap.
    final bottom = endsSection ? _rowGap : _rowGap / 2;
    return ExampleAnimationRow(
      key: PageStorageKey<int>(index),
      heading: heading == null
          ? null
          : Padding(
              padding: EdgeInsets.only(
                  top: spacing / 6 + (index == 0 ? spacing : 0)),
              child: _center(Align(
                  alignment: AlignmentDirectional.centerStart, child: heading)),
            ),
      child: Padding(
        padding: EdgeInsets.only(
          top: heading == null ? _rowGap / 2 : spacing / 4,
          bottom: bottom + (last ? spacing : 0),
        ),
        child: _center(row.content),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Any Borders'), actions: [
        TextButton.icon(
            icon: const Icon(Icons.architecture),
            label: const Text('Inspect corners'),
            onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                    builder: (_) => const CornerInspector()))),
      ]),
      body: ListView.builder(
        padding: EdgeInsets.zero,
        addAutomaticKeepAlives: false,
        itemCount: _rows.length,
        itemBuilder: _buildRow,
      ),
    );
  }
}

class E extends StatefulWidget {
  final String title;
  final AnyDecoration begin;
  final AnyDecoration end;
  final Size beginSize;
  final Size endSize;
  final bool showLayoutBounds;

  const E({
    super.key,
    required this.title,
    required this.begin,
    required this.end,
    this.beginSize = const Size(w, h),
    this.endSize = const Size(w, h),
    this.showLayoutBounds = false,
  });

  @override
  State<E> createState() => _EState();
}

class _EState extends State<E> {
  late AnyDecorationTween _tween =
      AnyDecorationTween(begin: widget.begin, end: widget.end);

  @override
  void didUpdateWidget(covariant E oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.begin != widget.begin || oldWidget.end != widget.end) {
      _tween = AnyDecorationTween(
        begin: widget.begin,
        end: widget.end,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final animation = ExampleAnimationRow.of(context);
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final decoration = _tween.evaluate(animation);
        final size =
            Size.lerp(widget.beginSize, widget.endSize, animation.value)!;

        return ConstrainedBox(
          constraints: constraints,
          child: Center(
            child: Container(
              width: size.width,
              height: size.height,
              decoration: decoration,
              // The circle can overflow these layout bounds without stretching.
              foregroundDecoration: widget.showLayoutBounds
                  ? BoxDecoration(border: Border.all(color: Colors.black38))
                  : null,
              child: Center(
                child: Text(widget.title, style: titleStyle),
              ),
            ),
          ),
        );
      },
    );
  }
}
