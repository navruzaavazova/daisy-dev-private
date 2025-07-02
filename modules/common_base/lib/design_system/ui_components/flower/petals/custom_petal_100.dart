import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomPetal100 extends StatelessWidget {
  const CustomPetal100({
    super.key,
    this.size,
    this.color,
    this.angle = 0,
    this.borderColor,
    this.borderWidth = 0,
    this.icon,
    this.iconSize = const Size(24, 24),
    this.iconAlignment = Alignment.center,
  });

  static const double _kBaseSize = 100;
  final double? size;
  final Color? color;
  final double angle;
  final Color? borderColor;
  final double borderWidth;
  final Widget? icon;
  final Size iconSize;
  final AlignmentGeometry iconAlignment;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final side = size ??
            math.min(
              constraints.maxWidth.isFinite ? constraints.maxWidth : _kBaseSize,
              constraints.maxHeight.isFinite
                  ? constraints.maxHeight
                  : _kBaseSize,
            );

        final petal = SizedBox(
          width: side,
          height: side * 0.87,
          child: Transform.rotate(
            angle: angle * math.pi / 180,
            child: CustomPaint(
              painter: _PetalPainter(
                fill: color ?? const Color(0xFF00523E),
                stroke: borderColor,
                strokeWidth: borderWidth,
              ),
            ),
          ),
        );

        if (icon == null) return petal;

        return SizedBox(
          width: side,
          height: side * 0.87,
          child: Stack(
            alignment: Alignment.center,
            children: [
              petal,
              Align(
                alignment: iconAlignment,
                child: SizedBox(
                  width: iconSize.width,
                  height: iconSize.height,
                  child: icon,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PetalPainter extends CustomPainter {
  _PetalPainter({
    required this.fill,
    this.stroke,
    this.strokeWidth = 0,
  });

  final Color fill;
  final Color? stroke;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _petalPath(size);

    final paintFill = Paint()
      ..style = PaintingStyle.fill
      ..color = fill;
    canvas.drawPath(path, paintFill);

    if (stroke != null && strokeWidth > 0) {
      final paintStroke = Paint()
        ..style = PaintingStyle.stroke
        ..color = stroke!
        ..strokeWidth = strokeWidth
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(path, paintStroke);
    }
  }

  Path _petalPath(Size size) {
    final path_0 = Path();
    path_0.moveTo(size.width * 0.1268348, size.height * 0.8470679);
    path_0.cubicTo(
        size.width * 0.1289636,
        size.height * 0.8479527,
        size.width * 0.1311220,
        size.height * 0.8487313,
        size.width * 0.1332811,
        size.height * 0.8495107);
    path_0.cubicTo(
        size.width * 0.1354098,
        size.height * 0.8503955,
        size.width * 0.1375689,
        size.height * 0.8511741,
        size.width * 0.1397273,
        size.height * 0.8519527);
    path_0.cubicTo(
        size.width * 0.1418561,
        size.height * 0.8528384,
        size.width * 0.1440152,
        size.height * 0.8536170,
        size.width * 0.1461735,
        size.height * 0.8543955);
    path_0.cubicTo(
        size.width * 0.1483023,
        size.height * 0.8552804,
        size.width * 0.1504614,
        size.height * 0.8560598,
        size.width * 0.1526205,
        size.height * 0.8568384);
    path_0.cubicTo(
        size.width * 0.1547492,
        size.height * 0.8577232,
        size.width * 0.1569076,
        size.height * 0.8585018,
        size.width * 0.1590667,
        size.height * 0.8592813);
    path_0.cubicTo(
        size.width * 0.1611955,
        size.height * 0.8601661,
        size.width * 0.1633545,
        size.height * 0.8609446,
        size.width * 0.1655129,
        size.height * 0.8617232);
    path_0.cubicTo(
        size.width * 0.1676417,
        size.height * 0.8626089,
        size.width * 0.1698008,
        size.height * 0.8633875,
        size.width * 0.1719591,
        size.height * 0.8641661);
    path_0.cubicTo(
        size.width * 0.1740879,
        size.height * 0.8650509,
        size.width * 0.1762470,
        size.height * 0.8658304,
        size.width * 0.1784053,
        size.height * 0.8666089);
    path_0.cubicTo(
        size.width * 0.1805348,
        size.height * 0.8674938,
        size.width * 0.1826932,
        size.height * 0.8682723,
        size.width * 0.1848523,
        size.height * 0.8690509);
    path_0.cubicTo(
        size.width * 0.1869811,
        size.height * 0.8699366,
        size.width * 0.1891394,
        size.height * 0.8707152,
        size.width * 0.1912985,
        size.height * 0.8714937);
    path_0.cubicTo(
        size.width * 0.1934273,
        size.height * 0.8723786,
        size.width * 0.1955864,
        size.height * 0.8731580,
        size.width * 0.1977447,
        size.height * 0.8739366);
    path_0.cubicTo(
        size.width * 0.1998735,
        size.height * 0.8748214,
        size.width * 0.2020326,
        size.height * 0.8756000,
        size.width * 0.2041909,
        size.height * 0.8763795);
    path_0.cubicTo(
        size.width * 0.2063197,
        size.height * 0.8772286,
        size.width * 0.2084788,
        size.height * 0.8780080,
        size.width * 0.2106379,
        size.height * 0.8788214);
    path_0.cubicTo(
        size.width * 0.2127667,
        size.height * 0.8797071,
        size.width * 0.2149250,
        size.height * 0.8804500,
        size.width * 0.2170841,
        size.height * 0.8812643);
    path_0.cubicTo(
        size.width * 0.2192129,
        size.height * 0.8821491,
        size.width * 0.2213712,
        size.height * 0.8828929,
        size.width * 0.2235303,
        size.height * 0.8837071);
    path_0.cubicTo(
        size.width * 0.2256591,
        size.height * 0.8845563,
        size.width * 0.2278182,
        size.height * 0.8853357,
        size.width * 0.2299765,
        size.height * 0.8861500);
    path_0.cubicTo(
        size.width * 0.2321053,
        size.height * 0.8870348,
        size.width * 0.2342644,
        size.height * 0.8877777,
        size.width * 0.2364227,
        size.height * 0.8885920);
    path_0.cubicTo(
        size.width * 0.2385515,
        size.height * 0.8894420,
        size.width * 0.2407106,
        size.height * 0.8902205,
        size.width * 0.2428697,
        size.height * 0.8910348);
    path_0.cubicTo(
        size.width * 0.2449985,
        size.height * 0.8918848,
        size.width * 0.2471568,
        size.height * 0.8926634,
        size.width * 0.2493159,
        size.height * 0.8934732);
    path_0.cubicTo(
        size.width * 0.2514447,
        size.height * 0.8943304,
        size.width * 0.2536030,
        size.height * 0.8951071,
        size.width * 0.2557621,
        size.height * 0.8959196);
    path_0.cubicTo(
        size.width * 0.2578909,
        size.height * 0.8967679,
        size.width * 0.2600500,
        size.height * 0.8975446,
        size.width * 0.2622083,
        size.height * 0.8983661);
    path_0.cubicTo(
        size.width * 0.2643371,
        size.height * 0.8992143,
        size.width * 0.2664962,
        size.height * 0.8999911,
        size.width * 0.2686545,
        size.height * 0.9008036);
    path_0.cubicTo(
        size.width * 0.2707833,
        size.height * 0.9016518,
        size.width * 0.2729424,
        size.height * 0.9024375,
        size.width * 0.2751015,
        size.height * 0.9032500);
    path_0.cubicTo(
        size.width * 0.2772303,
        size.height * 0.9040982,
        size.width * 0.2793886,
        size.height * 0.9048750,
        size.width * 0.2815477,
        size.height * 0.9056875);
    path_0.cubicTo(
        size.width * 0.2836765,
        size.height * 0.9065357,
        size.width * 0.2858348,
        size.height * 0.9073214,
        size.width * 0.2879939,
        size.height * 0.9081339);
    path_0.cubicTo(
        size.width * 0.2901227,
        size.height * 0.9089821,
        size.width * 0.2922818,
        size.height * 0.9097589,
        size.width * 0.2944402,
        size.height * 0.9105714);
    path_0.cubicTo(
        size.width * 0.2965689,
        size.height * 0.9114286,
        size.width * 0.2987280,
        size.height * 0.9122054,
        size.width * 0.3008864,
        size.height * 0.9130179);
    path_0.cubicTo(
        size.width * 0.3030152,
        size.height * 0.9138661,
        size.width * 0.3051742,
        size.height * 0.9146429,
        size.width * 0.3073333,
        size.height * 0.9154643);
    path_0.cubicTo(
        size.width * 0.3094621,
        size.height * 0.9163125,
        size.width * 0.3116205,
        size.height * 0.9170893,
        size.width * 0.3137795,
        size.height * 0.9179018);
    path_0.cubicTo(
        size.width * 0.3159083,
        size.height * 0.9187500,
        size.width * 0.3180970,
        size.height * 0.9195357,
        size.width * 0.3202258,
        size.height * 0.9203482);
    path_0.cubicTo(
        size.width * 0.3223545,
        size.height * 0.9211964,
        size.width * 0.3245136,
        size.height * 0.9219732,
        size.width * 0.3266720,
        size.height * 0.9227857);
    path_0.cubicTo(
        size.width * 0.3288008,
        size.height * 0.9236429,
        size.width * 0.3309598,
        size.height * 0.9244196,
        size.width * 0.3331182,
        size.height * 0.9252321);
    path_0.cubicTo(
        size.width * 0.3352470,
        size.height * 0.9260804,
        size.width * 0.3374061,
        size.height * 0.9268571,
        size.width * 0.3395652,
        size.height * 0.9276696);
    path_0.cubicTo(
        size.width * 0.3416939,
        size.height * 0.9285268,
        size.width * 0.3438826,
        size.height * 0.9293036,
        size.width * 0.3460114,
        size.height * 0.9301161);
    path_0.cubicTo(
        size.width * 0.3481402,
        size.height * 0.9309643,
        size.width * 0.3502985,
        size.height * 0.9317411,
        size.width * 0.3524576,
        size.height * 0.9325625);
    path_0.cubicTo(
        size.width * 0.3545864,
        size.height * 0.9334107,
        size.width * 0.3567455,
        size.height * 0.9341875,
        size.width * 0.3589038,
        size.height * 0.9350000);
    path_0.cubicTo(
        size.width * 0.3610326,
        size.height * 0.9358482,
        size.width * 0.3631917,
        size.height * 0.9366339,
        size.width * 0.3653500,
        size.height * 0.9374464);
    path_0.cubicTo(
        size.width * 0.3674788,
        size.height * 0.9382946,
        size.width * 0.3696682,
        size.height * 0.9390714,
        size.width * 0.3717970,
        size.height * 0.9398839);
    path_0.cubicTo(
        size.width * 0.3738356,
        size.height * 0.9407054,
        size.width * 0.3759045,
        size.height * 0.9414464,
        size.width * 0.3779735,
        size.height * 0.9422232);
    path_0.cubicTo(
        size.width * 0.3816614,
        size.height * 0.9437143,
        size.width * 0.3853795,
        size.height * 0.9451607,
        size.width * 0.3890970,
        size.height * 0.9465089);
    path_0.cubicTo(
        size.width * 0.3912856,
        size.height * 0.9473571,
        size.width * 0.3934742,
        size.height * 0.9482054,
        size.width * 0.3956636,
        size.height * 0.9489821);
    path_0.cubicTo(
        size.width * 0.3978523,
        size.height * 0.9498304,
        size.width * 0.4000409,
        size.height * 0.9506875,
        size.width * 0.4022295,
        size.height * 0.9514643);
    path_0.cubicTo(
        size.width * 0.4044182,
        size.height * 0.9523125,
        size.width * 0.4066076,
        size.height * 0.9531607,
        size.width * 0.4087962,
        size.height * 0.9539375);
    path_0.cubicTo(
        size.width * 0.4109848,
        size.height * 0.9547946,
        size.width * 0.4131432,
        size.height * 0.9556071,
        size.width * 0.4153621,
        size.height * 0.9564196);
    path_0.cubicTo(
        size.width * 0.4175508,
        size.height * 0.9572679,
        size.width * 0.4197394,
        size.height * 0.9581161,
        size.width * 0.4219288,
        size.height * 0.9588929);
    path_0.cubicTo(
        size.width * 0.4241174,
        size.height * 0.9597500,
        size.width * 0.4263061,
        size.height * 0.9605982,
        size.width * 0.4284947,
        size.height * 0.9613750);
    path_0.cubicTo(
        size.width * 0.4306833,
        size.height * 0.9622232,
        size.width * 0.4328720,
        size.height * 0.9630714,
        size.width * 0.4350614,
        size.height * 0.9638571);
    path_0.cubicTo(
        size.width * 0.4372500,
        size.height * 0.9647054,
        size.width * 0.4394386,
        size.height * 0.9655536,
        size.width * 0.4416273,
        size.height * 0.9663304);
    path_0.cubicTo(
        size.width * 0.4438159,
        size.height * 0.9671786,
        size.width * 0.4459750,
        size.height * 0.9679911,
        size.width * 0.4481939,
        size.height * 0.9688125);
    path_0.cubicTo(
        size.width * 0.5299576,
        size.height * 1.000420,
        size.width * 0.6206568,
        size.height * 1.002866,
        size.width * 0.7087773,
        size.height * 0.9690536);
    path_0.cubicTo(
        size.width * 0.9297197,
        size.height * 0.8843089,
        size.width * 1.050614,
        size.height * 0.6041518,
        size.width * 0.9788333,
        size.height * 0.3432884);
    path_0.cubicTo(
        size.width * 0.9070530,
        size.height * 0.08242411,
        size.width * 0.6697689,
        size.height * -0.06030946,
        size.width * 0.4488235,
        size.height * 0.02443857);
    path_0.cubicTo(
        size.width * 0.3607030,
        size.height * 0.05824571,
        size.width * 0.2885333,
        size.height * 0.1231339,
        size.width * 0.2381318,
        size.height * 0.2054750);
    path_0.cubicTo(
        size.width * 0.2367530,
        size.height * 0.2076348,
        size.width * 0.2354038,
        size.height * 0.2098295,
        size.width * 0.2340545,
        size.height * 0.2120241);
    path_0.cubicTo(
        size.width * 0.2326750,
        size.height * 0.2141839,
        size.width * 0.2313258,
        size.height * 0.2163786,
        size.width * 0.2299765,
        size.height * 0.2185732);
    path_0.cubicTo(
        size.width * 0.2285977,
        size.height * 0.2207321,
        size.width * 0.2272485,
        size.height * 0.2229625,
        size.width * 0.2258992,
        size.height * 0.2251571);
    path_0.cubicTo(
        size.width * 0.2245197,
        size.height * 0.2273170,
        size.width * 0.2231705,
        size.height * 0.2295116,
        size.width * 0.2218212,
        size.height * 0.2317063);
    path_0.cubicTo(
        size.width * 0.2204417,
        size.height * 0.2339018,
        size.width * 0.2190924,
        size.height * 0.2360964,
        size.width * 0.2177432,
        size.height * 0.2382911);
    path_0.cubicTo(
        size.width * 0.2163644,
        size.height * 0.2404509,
        size.width * 0.2150152,
        size.height * 0.2426455,
        size.width * 0.2136659,
        size.height * 0.2448402);
    path_0.cubicTo(
        size.width * 0.2122864,
        size.height * 0.2469991,
        size.width * 0.2109371,
        size.height * 0.2491946,
        size.width * 0.2095879,
        size.height * 0.2514241);
    path_0.cubicTo(
        size.width * 0.2082091,
        size.height * 0.2535839,
        size.width * 0.2068598,
        size.height * 0.2557786,
        size.width * 0.2055106,
        size.height * 0.2579732);
    path_0.cubicTo(
        size.width * 0.2041311,
        size.height * 0.2601330,
        size.width * 0.2027818,
        size.height * 0.2623634,
        size.width * 0.2014326,
        size.height * 0.2645580);
    path_0.cubicTo(
        size.width * 0.1990939,
        size.height * 0.2682393,
        size.width * 0.1967856,
        size.height * 0.2719920,
        size.width * 0.1945667,
        size.height * 0.2757446);
    path_0.cubicTo(
        size.width * 0.1933076,
        size.height * 0.2777973,
        size.width * 0.1919879,
        size.height * 0.2798509,
        size.width * 0.1907288,
        size.height * 0.2819036);
    path_0.cubicTo(
        size.width * 0.1894091,
        size.height * 0.2840634,
        size.width * 0.1880303,
        size.height * 0.2861875,
        size.width * 0.1867114,
        size.height * 0.2883464);
    path_0.cubicTo(
        size.width * 0.1853917,
        size.height * 0.2905063,
        size.width * 0.1840129,
        size.height * 0.2926304,
        size.width * 0.1827235,
        size.height * 0.2947893);
    path_0.cubicTo(
        size.width * 0.1814038,
        size.height * 0.2969491,
        size.width * 0.1800250,
        size.height * 0.2990732,
        size.width * 0.1787053,
        size.height * 0.3012321);
    path_0.cubicTo(
        size.width * 0.1773864,
        size.height * 0.3033920,
        size.width * 0.1760068,
        size.height * 0.3055161,
        size.width * 0.1746879,
        size.height * 0.3076750);
    path_0.cubicTo(
        size.width * 0.1733682,
        size.height * 0.3098348,
        size.width * 0.1719894,
        size.height * 0.3119589,
        size.width * 0.1706697,
        size.height * 0.3141179);
    path_0.cubicTo(
        size.width * 0.1693205,
        size.height * 0.3162777,
        size.width * 0.1679720,
        size.height * 0.3184018,
        size.width * 0.1666523,
        size.height * 0.3205607);
    path_0.cubicTo(
        size.width * 0.1653030,
        size.height * 0.3227205,
        size.width * 0.1639538,
        size.height * 0.3248446,
        size.width * 0.1626348,
        size.height * 0.3270036);
    path_0.cubicTo(
        size.width * 0.1612856,
        size.height * 0.3291634,
        size.width * 0.1599364,
        size.height * 0.3312875,
        size.width * 0.1586470,
        size.height * 0.3334464);
    path_0.cubicTo(
        size.width * 0.1572977,
        size.height * 0.3356062,
        size.width * 0.1559485,
        size.height * 0.3377304,
        size.width * 0.1546288,
        size.height * 0.3399250);
    path_0.cubicTo(
        size.width * 0.1532795,
        size.height * 0.3420839,
        size.width * 0.1519303,
        size.height * 0.3442080,
        size.width * 0.1506114,
        size.height * 0.3463679);
    path_0.cubicTo(
        size.width * 0.1492621,
        size.height * 0.3485268,
        size.width * 0.1479129,
        size.height * 0.3506509,
        size.width * 0.1466235,
        size.height * 0.3528107);
    path_0.cubicTo(
        size.width * 0.1452742,
        size.height * 0.3549696,
        size.width * 0.1439250,
        size.height * 0.3570938,
        size.width * 0.1426061,
        size.height * 0.3592536);
    path_0.cubicTo(
        size.width * 0.1412568,
        size.height * 0.3614125,
        size.width * 0.1399076,
        size.height * 0.3635366,
        size.width * 0.1386182,
        size.height * 0.3656964);
    path_0.cubicTo(
        size.width * 0.1372689,
        size.height * 0.3678554,
        size.width * 0.1359197,
        size.height * 0.3699795,
        size.width * 0.1346000,
        size.height * 0.3721393);
    path_0.cubicTo(
        size.width * 0.1332508,
        size.height * 0.3742982,
        size.width * 0.1319015,
        size.height * 0.3764223,
        size.width * 0.1305826,
        size.height * 0.3785821);
    path_0.cubicTo(
        size.width * 0.1292333,
        size.height * 0.3807411,
        size.width * 0.1278841,
        size.height * 0.3828652,
        size.width * 0.1265652,
        size.height * 0.3850250);
    path_0.cubicTo(
        size.width * 0.1252159,
        size.height * 0.3871839,
        size.width * 0.1238667,
        size.height * 0.3893080,
        size.width * 0.1225773,
        size.height * 0.3914679);
    path_0.cubicTo(
        size.width * 0.1212280,
        size.height * 0.3936268,
        size.width * 0.1198788,
        size.height * 0.3957509,
        size.width * 0.1185591,
        size.height * 0.3979107);
    path_0.cubicTo(
        size.width * 0.1172098,
        size.height * 0.4000696,
        size.width * 0.1158606,
        size.height * 0.4021937,
        size.width * 0.1145417,
        size.height * 0.4043536);
    path_0.cubicTo(
        size.width * 0.1131924,
        size.height * 0.4065125,
        size.width * 0.1118432,
        size.height * 0.4086366,
        size.width * 0.1105538,
        size.height * 0.4107964);
    path_0.cubicTo(
        size.width * 0.1092045,
        size.height * 0.4129554,
        size.width * 0.1078553,
        size.height * 0.4150795,
        size.width * 0.1065364,
        size.height * 0.4172393);
    path_0.cubicTo(
        size.width * 0.1051871,
        size.height * 0.4193982,
        size.width * 0.1038379,
        size.height * 0.4215223,
        size.width * 0.1025182,
        size.height * 0.4236821);
    path_0.cubicTo(
        size.width * 0.1011689,
        size.height * 0.4258411,
        size.width * 0.09981970,
        size.height * 0.4279652,
        size.width * 0.09850076,
        size.height * 0.4301250);
    path_0.cubicTo(
        size.width * 0.09715152,
        size.height * 0.4322839,
        size.width * 0.09580227,
        size.height * 0.4344080,
        size.width * 0.09451288,
        size.height * 0.4365670);
    path_0.cubicTo(
        size.width * 0.09316364,
        size.height * 0.4387268,
        size.width * 0.09181439,
        size.height * 0.4408509,
        size.width * 0.09049545,
        size.height * 0.4430098);
    path_0.cubicTo(
        size.width * 0.08914621,
        size.height * 0.4451339,
        size.width * 0.08779697,
        size.height * 0.4472937,
        size.width * 0.08650758,
        size.height * 0.4494527);
    path_0.cubicTo(
        size.width * 0.08515833,
        size.height * 0.4516125,
        size.width * 0.08380909,
        size.height * 0.4537366,
        size.width * 0.08248939,
        size.height * 0.4559313);
    path_0.cubicTo(
        size.width * 0.08114015,
        size.height * 0.4580554,
        size.width * 0.07979091,
        size.height * 0.4602143,
        size.width * 0.07850227,
        size.height * 0.4623741);
    path_0.cubicTo(
        size.width * 0.07715303,
        size.height * 0.4644982,
        size.width * 0.07580379,
        size.height * 0.4666571,
        size.width * 0.07448417,
        size.height * 0.4688170);
    path_0.cubicTo(
        size.width * 0.07313500,
        size.height * 0.4709411,
        size.width * 0.07178576,
        size.height * 0.4731000,
        size.width * 0.07049652,
        size.height * 0.4752598);
    path_0.cubicTo(
        size.width * 0.06914727,
        size.height * 0.4773839,
        size.width * 0.06779795,
        size.height * 0.4795429,
        size.width * 0.06647864,
        size.height * 0.4817027);
    path_0.cubicTo(
        size.width * 0.06512939,
        size.height * 0.4838268,
        size.width * 0.06378023,
        size.height * 0.4859857,
        size.width * 0.06249098,
        size.height * 0.4881455);
    path_0.cubicTo(
        size.width * 0.06114174,
        size.height * 0.4902696,
        size.width * 0.05979250,
        size.height * 0.4924286,
        size.width * 0.05847326,
        size.height * 0.4945884);
    path_0.cubicTo(
        size.width * 0.05712402,
        size.height * 0.4967125,
        size.width * 0.05577477,
        size.height * 0.4988714,
        size.width * 0.05445553,
        size.height * 0.5010312);
    path_0.cubicTo(
        size.width * 0.05310629,
        size.height * 0.5031554,
        size.width * 0.05175705,
        size.height * 0.5053143,
        size.width * 0.05043780,
        size.height * 0.5074741);
    path_0.cubicTo(
        size.width * 0.04908856,
        size.height * 0.5095982,
        size.width * 0.04773932,
        size.height * 0.5117571,
        size.width * 0.04642008,
        size.height * 0.5139170);
    path_0.cubicTo(
        size.width * 0.04507083,
        size.height * 0.5160411,
        size.width * 0.04372152,
        size.height * 0.5181652,
        size.width * 0.04243227,
        size.height * 0.5203598);
    path_0.cubicTo(
        size.width * 0.04105303,
        size.height * 0.5224839,
        size.width * 0.03970379,
        size.height * 0.5246429,
        size.width * 0.03841455,
        size.height * 0.5268027);
    path_0.cubicTo(
        size.width * 0.03703530,
        size.height * 0.5289268,
        size.width * 0.03571606,
        size.height * 0.5310857,
        size.width * 0.03442682,
        size.height * 0.5332455);
    path_0.cubicTo(
        size.width * 0.002194962,
        size.height * 0.5833714,
        size.width * -0.009438485,
        size.height * 0.6507027,
        size.width * 0.008281515,
        size.height * 0.7151312);
    path_0.cubicTo(
        size.width * 0.02600152,
        size.height * 0.7795598,
        size.width * 0.06893735,
        size.height * 0.8259339,
        size.width * 0.1199689,
        size.height * 0.8441295);
    path_0.cubicTo(
        size.width * 0.1220977,
        size.height * 0.8450143,
        size.width * 0.1242561,
        size.height * 0.8457938,
        size.width * 0.1264152,
        size.height * 0.8465723);
    path_0.lineTo(size.width * 0.1268348, size.height * 0.8470679);
    path_0.close();
    return path_0;
  }

  @override
  bool shouldRepaint(covariant _PetalPainter old) {
    return old.fill != fill ||
        old.stroke != stroke ||
        old.strokeWidth != strokeWidth;
  }
}
