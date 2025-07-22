import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomPetal80 extends StatelessWidget {
  const CustomPetal80({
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
    path_0.moveTo(size.width * 0.1361582, size.height * 0.8582602);
    path_0.cubicTo(
        size.width * 0.1382016,
        size.height * 0.8590680,
        size.width * 0.1402459,
        size.height * 0.8598379,
        size.width * 0.1422893,
        size.height * 0.8605699);
    path_0.cubicTo(
        size.width * 0.1443008,
        size.height * 0.8613777,
        size.width * 0.1463770,
        size.height * 0.8621476,
        size.width * 0.1484205,
        size.height * 0.8628796);
    path_0.cubicTo(
        size.width * 0.1504648,
        size.height * 0.8636874,
        size.width * 0.1525082,
        size.height * 0.8644194,
        size.width * 0.1545516,
        size.height * 0.8651883);
    path_0.cubicTo(
        size.width * 0.1565959,
        size.height * 0.8659971,
        size.width * 0.1586393,
        size.height * 0.8667282,
        size.width * 0.1606836,
        size.height * 0.8674981);
    path_0.cubicTo(
        size.width * 0.1626943,
        size.height * 0.8683068,
        size.width * 0.1647705,
        size.height * 0.8690379,
        size.width * 0.1668148,
        size.height * 0.8698078);
    path_0.cubicTo(
        size.width * 0.1688582,
        size.height * 0.8706165,
        size.width * 0.1709016,
        size.height * 0.8713476,
        size.width * 0.1729459,
        size.height * 0.8721175);
    path_0.cubicTo(
        size.width * 0.1749574,
        size.height * 0.8729262,
        size.width * 0.1770336,
        size.height * 0.8736573,
        size.width * 0.1790770,
        size.height * 0.8744272);
    path_0.cubicTo(
        size.width * 0.1811205,
        size.height * 0.8752359,
        size.width * 0.1831648,
        size.height * 0.8759670,
        size.width * 0.1852082,
        size.height * 0.8767369);
    path_0.cubicTo(
        size.width * 0.1872197,
        size.height * 0.8775456,
        size.width * 0.1892959,
        size.height * 0.8782767,
        size.width * 0.1913402,
        size.height * 0.8790466);
    path_0.cubicTo(
        size.width * 0.1933836,
        size.height * 0.8798544,
        size.width * 0.1954270,
        size.height * 0.8805864,
        size.width * 0.1974713,
        size.height * 0.8813563);
    path_0.cubicTo(
        size.width * 0.1995148,
        size.height * 0.8821641,
        size.width * 0.2015582,
        size.height * 0.8828961,
        size.width * 0.2036025,
        size.height * 0.8836660);
    path_0.cubicTo(
        size.width * 0.2056459,
        size.height * 0.8844738,
        size.width * 0.2076902,
        size.height * 0.8852058,
        size.width * 0.2097336,
        size.height * 0.8859748);
    path_0.cubicTo(
        size.width * 0.2117770,
        size.height * 0.8867835,
        size.width * 0.2138213,
        size.height * 0.8875146,
        size.width * 0.2158648,
        size.height * 0.8882845);
    path_0.cubicTo(
        size.width * 0.2179090,
        size.height * 0.8890932,
        size.width * 0.2199525,
        size.height * 0.8898243,
        size.width * 0.2219959,
        size.height * 0.8905942);
    path_0.cubicTo(
        size.width * 0.2240402,
        size.height * 0.8914029,
        size.width * 0.2260836,
        size.height * 0.8921340,
        size.width * 0.2281279,
        size.height * 0.8929039);
    path_0.cubicTo(
        size.width * 0.2301713,
        size.height * 0.8937126,
        size.width * 0.2322148,
        size.height * 0.8944437,
        size.width * 0.2342590,
        size.height * 0.8952136);
    path_0.cubicTo(
        size.width * 0.2363025,
        size.height * 0.8960223,
        size.width * 0.2383467,
        size.height * 0.8967534,
        size.width * 0.2403902,
        size.height * 0.8975233);
    path_0.cubicTo(
        size.width * 0.2424016,
        size.height * 0.8983320,
        size.width * 0.2444779,
        size.height * 0.8990631,
        size.width * 0.2465213,
        size.height * 0.8998330);
    path_0.cubicTo(
        size.width * 0.2485648,
        size.height * 0.9006417,
        size.width * 0.2506090,
        size.height * 0.9013728,
        size.width * 0.2526525,
        size.height * 0.9021427);
    path_0.cubicTo(
        size.width * 0.2546967,
        size.height * 0.9029505,
        size.width * 0.2567402,
        size.height * 0.9036825,
        size.width * 0.2587836,
        size.height * 0.9044524);
    path_0.cubicTo(
        size.width * 0.2608279,
        size.height * 0.9052602,
        size.width * 0.2628713,
        size.height * 0.9059922,
        size.width * 0.2649156,
        size.height * 0.9067621);
    path_0.cubicTo(
        size.width * 0.2669270,
        size.height * 0.9075699,
        size.width * 0.2690025,
        size.height * 0.9083010,
        size.width * 0.2710467,
        size.height * 0.9090709);
    path_0.cubicTo(
        size.width * 0.2730902,
        size.height * 0.9098796,
        size.width * 0.2751344,
        size.height * 0.9106107,
        size.width * 0.2771779,
        size.height * 0.9113806);
    path_0.cubicTo(
        size.width * 0.2792213,
        size.height * 0.9121893,
        size.width * 0.2812656,
        size.height * 0.9129204,
        size.width * 0.2833090,
        size.height * 0.9136903);
    path_0.cubicTo(
        size.width * 0.2853533,
        size.height * 0.9144990,
        size.width * 0.2873967,
        size.height * 0.9152301,
        size.width * 0.2894402,
        size.height * 0.9160000);
    path_0.cubicTo(
        size.width * 0.2914844,
        size.height * 0.9168087,
        size.width * 0.2935279,
        size.height * 0.9175398,
        size.width * 0.2955721,
        size.height * 0.9183097);
    path_0.cubicTo(
        size.width * 0.2976156,
        size.height * 0.9191184,
        size.width * 0.2996590,
        size.height * 0.9198495,
        size.width * 0.3017033,
        size.height * 0.9206194);
    path_0.cubicTo(
        size.width * 0.3037467,
        size.height * 0.9214282,
        size.width * 0.3057910,
        size.height * 0.9221592,
        size.width * 0.3078344,
        size.height * 0.9229291);
    path_0.cubicTo(
        size.width * 0.3098779,
        size.height * 0.9237369,
        size.width * 0.3119221,
        size.height * 0.9244689,
        size.width * 0.3139656,
        size.height * 0.9252388);
    path_0.cubicTo(
        size.width * 0.3159770,
        size.height * 0.9260466,
        size.width * 0.3180533,
        size.height * 0.9267786,
        size.width * 0.3200967,
        size.height * 0.9275485);
    path_0.cubicTo(
        size.width * 0.3221410,
        size.height * 0.9283563,
        size.width * 0.3241844,
        size.height * 0.9290874,
        size.width * 0.3262279,
        size.height * 0.9298573);
    path_0.cubicTo(
        size.width * 0.3282393,
        size.height * 0.9306660,
        size.width * 0.3303156,
        size.height * 0.9313971,
        size.width * 0.3323598,
        size.height * 0.9321670);
    path_0.cubicTo(
        size.width * 0.3344033,
        size.height * 0.9329757,
        size.width * 0.3364475,
        size.height * 0.9337068,
        size.width * 0.3384910,
        size.height * 0.9344767);
    path_0.cubicTo(
        size.width * 0.3405025,
        size.height * 0.9352854,
        size.width * 0.3425787,
        size.height * 0.9360165,
        size.width * 0.3446221,
        size.height * 0.9367864);
    path_0.cubicTo(
        size.width * 0.3466664,
        size.height * 0.9375951,
        size.width * 0.3487098,
        size.height * 0.9383262,
        size.width * 0.3507533,
        size.height * 0.9390961);
    path_0.cubicTo(
        size.width * 0.3527975,
        size.height * 0.9399049,
        size.width * 0.3548410,
        size.height * 0.9406359,
        size.width * 0.3568844,
        size.height * 0.9414058);
    path_0.cubicTo(
        size.width * 0.3588959,
        size.height * 0.9422136,
        size.width * 0.3609721,
        size.height * 0.9429456,
        size.width * 0.3630164,
        size.height * 0.9437155);
    path_0.cubicTo(
        size.width * 0.3650598,
        size.height * 0.9445233,
        size.width * 0.3671041,
        size.height * 0.9452553,
        size.width * 0.3691475,
        size.height * 0.9460252);
    path_0.cubicTo(
        size.width * 0.3711590,
        size.height * 0.9468330,
        size.width * 0.3732352,
        size.height * 0.9475650,
        size.width * 0.3752787,
        size.height * 0.9483350);
    path_0.cubicTo(
        size.width * 0.3773221,
        size.height * 0.9491427,
        size.width * 0.3793664,
        size.height * 0.9498738,
        size.width * 0.3814098,
        size.height * 0.9506437);
    path_0.cubicTo(
        size.width * 0.3834541,
        size.height * 0.9514524,
        size.width * 0.3854975,
        size.height * 0.9521835,
        size.width * 0.3875410,
        size.height * 0.9529534);
    path_0.cubicTo(
        size.width * 0.3895525,
        size.height * 0.9537621,
        size.width * 0.3916287,
        size.height * 0.9544932,
        size.width * 0.3936730,
        size.height * 0.9552631);
    path_0.cubicTo(
        size.width * 0.3957164,
        size.height * 0.9560718,
        size.width * 0.3977598,
        size.height * 0.9568029,
        size.width * 0.3998041,
        size.height * 0.9575728);
    path_0.cubicTo(
        size.width * 0.4017828,
        size.height * 0.9583816,
        size.width * 0.4038262,
        size.height * 0.9590738,
        size.width * 0.4058377,
        size.height * 0.9598437);
    path_0.cubicTo(
        size.width * 0.4097959,
        size.height * 0.9614612,
        size.width * 0.4137533,
        size.height * 0.9629621,
        size.width * 0.4177434,
        size.height * 0.9644252);
    path_0.cubicTo(
        size.width * 0.4198197,
        size.height * 0.9652330,
        size.width * 0.4218959,
        size.height * 0.9660029,
        size.width * 0.4240049,
        size.height * 0.9667728);
    path_0.cubicTo(
        size.width * 0.4260811,
        size.height * 0.9675816,
        size.width * 0.4281574,
        size.height * 0.9683515,
        size.width * 0.4302336,
        size.height * 0.9691214);
    path_0.cubicTo(
        size.width * 0.4323098,
        size.height * 0.9699291,
        size.width * 0.4343861,
        size.height * 0.9706990,
        size.width * 0.4364943,
        size.height * 0.9714660);
    path_0.cubicTo(
        size.width * 0.4385705,
        size.height * 0.9722816,
        size.width * 0.4406467,
        size.height * 0.9730485,
        size.width * 0.4427230,
        size.height * 0.9738155);
    path_0.cubicTo(
        size.width * 0.5241820,
        size.height * 1.005155,
        size.width * 0.6143992,
        size.height * 1.007417,
        size.width * 0.7020541,
        size.height * 0.9736214);
    path_0.cubicTo(
        size.width * 0.9229426,
        size.height * 0.8884777,
        size.width * 1.043820,
        size.height * 0.6069748,
        size.width * 0.9720246,
        size.height * 0.3449117);
    path_0.cubicTo(
        size.width * 0.9002705,
        size.height * 0.08281068,
        size.width * 0.6630279,
        size.height * -0.06061573,
        size.width * 0.4421713,
        size.height * 0.02457010);
    path_0.cubicTo(
        size.width * 0.3545164,
        size.height * 0.05836728,
        size.width * 0.2826279,
        size.height * 0.1231136,
        size.width * 0.2322475,
        size.height * 0.2052583);
    path_0.cubicTo(
        size.width * 0.2309500,
        size.height * 0.2073369,
        size.width * 0.2296525,
        size.height * 0.2094155,
        size.width * 0.2283549,
        size.height * 0.2114942);
    path_0.cubicTo(
        size.width * 0.2270566,
        size.height * 0.2135728,
        size.width * 0.2257590,
        size.height * 0.2156515,
        size.width * 0.2244615,
        size.height * 0.2177301);
    path_0.cubicTo(
        size.width * 0.2231639,
        size.height * 0.2198087,
        size.width * 0.2218664,
        size.height * 0.2218874,
        size.width * 0.2205689,
        size.height * 0.2240049);
    path_0.cubicTo(
        size.width * 0.2192713,
        size.height * 0.2260835,
        size.width * 0.2179738,
        size.height * 0.2281612,
        size.width * 0.2166762,
        size.height * 0.2302408);
    path_0.cubicTo(
        size.width * 0.2141779,
        size.height * 0.2342049,
        size.width * 0.2116803,
        size.height * 0.2382087,
        size.width * 0.2092795,
        size.height * 0.2422505);
    path_0.cubicTo(
        size.width * 0.2080467,
        size.height * 0.2442515,
        size.width * 0.2067492,
        size.height * 0.2462534,
        size.width * 0.2055164,
        size.height * 0.2482932);
    path_0.cubicTo(
        size.width * 0.2042508,
        size.height * 0.2503340,
        size.width * 0.2029213,
        size.height * 0.2523738,
        size.width * 0.2016885,
        size.height * 0.2544524);
    path_0.cubicTo(
        size.width * 0.2004230,
        size.height * 0.2564932,
        size.width * 0.1990926,
        size.height * 0.2585330,
        size.width * 0.1978598,
        size.height * 0.2606117);
    path_0.cubicTo(
        size.width * 0.1965951,
        size.height * 0.2626515,
        size.width * 0.1952648,
        size.height * 0.2646922,
        size.width * 0.1940320,
        size.height * 0.2667709);
    path_0.cubicTo(
        size.width * 0.1927672,
        size.height * 0.2688107,
        size.width * 0.1914369,
        size.height * 0.2708505,
        size.width * 0.1902041,
        size.height * 0.2729291);
    path_0.cubicTo(
        size.width * 0.1889393,
        size.height * 0.2749699,
        size.width * 0.1876090,
        size.height * 0.2770097,
        size.width * 0.1863762,
        size.height * 0.2790883);
    path_0.cubicTo(
        size.width * 0.1851107,
        size.height * 0.2811282,
        size.width * 0.1837811,
        size.height * 0.2831689,
        size.width * 0.1825484,
        size.height * 0.2852476);
    path_0.cubicTo(
        size.width * 0.1812828,
        size.height * 0.2872874,
        size.width * 0.1799533,
        size.height * 0.2893282,
        size.width * 0.1787205,
        size.height * 0.2914068);
    path_0.cubicTo(
        size.width * 0.1774549,
        size.height * 0.2934466,
        size.width * 0.1761254,
        size.height * 0.2954864,
        size.width * 0.1748926,
        size.height * 0.2975650);
    path_0.cubicTo(
        size.width * 0.1736270,
        size.height * 0.2996058,
        size.width * 0.1722967,
        size.height * 0.3016456,
        size.width * 0.1710639,
        size.height * 0.3037243);
    path_0.cubicTo(
        size.width * 0.1697992,
        size.height * 0.3057641,
        size.width * 0.1684689,
        size.height * 0.3078049,
        size.width * 0.1672361,
        size.height * 0.3098835);
    path_0.cubicTo(
        size.width * 0.1659713,
        size.height * 0.3119233,
        size.width * 0.1646410,
        size.height * 0.3139631,
        size.width * 0.1634082,
        size.height * 0.3160417);
    path_0.cubicTo(
        size.width * 0.1621426,
        size.height * 0.3180825,
        size.width * 0.1608131,
        size.height * 0.3201223,
        size.width * 0.1595803,
        size.height * 0.3222010);
    path_0.cubicTo(
        size.width * 0.1583148,
        size.height * 0.3242408,
        size.width * 0.1569852,
        size.height * 0.3262816,
        size.width * 0.1557525,
        size.height * 0.3283602);
    path_0.cubicTo(
        size.width * 0.1544869,
        size.height * 0.3304000,
        size.width * 0.1531566,
        size.height * 0.3324398,
        size.width * 0.1519246,
        size.height * 0.3345184);
    path_0.cubicTo(
        size.width * 0.1506590,
        size.height * 0.3365592,
        size.width * 0.1493287,
        size.height * 0.3385990,
        size.width * 0.1480959,
        size.height * 0.3406777);
    path_0.cubicTo(
        size.width * 0.1468311,
        size.height * 0.3427175,
        size.width * 0.1455008,
        size.height * 0.3447583,
        size.width * 0.1442680,
        size.height * 0.3468369);
    path_0.cubicTo(
        size.width * 0.1430033,
        size.height * 0.3488767,
        size.width * 0.1416730,
        size.height * 0.3509175,
        size.width * 0.1404402,
        size.height * 0.3529961);
    path_0.cubicTo(
        size.width * 0.1391746,
        size.height * 0.3550359,
        size.width * 0.1378451,
        size.height * 0.3570757,
        size.width * 0.1366123,
        size.height * 0.3591544);
    path_0.cubicTo(
        size.width * 0.1353467,
        size.height * 0.3611951,
        size.width * 0.1340172,
        size.height * 0.3632350,
        size.width * 0.1327844,
        size.height * 0.3653136);
    path_0.cubicTo(
        size.width * 0.1315189,
        size.height * 0.3673534,
        size.width * 0.1301885,
        size.height * 0.3693942,
        size.width * 0.1289566,
        size.height * 0.3714728);
    path_0.cubicTo(
        size.width * 0.1276910,
        size.height * 0.3735126,
        size.width * 0.1263607,
        size.height * 0.3755524,
        size.width * 0.1251279,
        size.height * 0.3776311);
    path_0.cubicTo(
        size.width * 0.1238631,
        size.height * 0.3796718,
        size.width * 0.1225328,
        size.height * 0.3816728,
        size.width * 0.1213000,
        size.height * 0.3837524);
    path_0.cubicTo(
        size.width * 0.1200352,
        size.height * 0.3857922,
        size.width * 0.1187049,
        size.height * 0.3878320,
        size.width * 0.1174721,
        size.height * 0.3899107);
    path_0.cubicTo(
        size.width * 0.1162066,
        size.height * 0.3919515,
        size.width * 0.1148770,
        size.height * 0.3939913,
        size.width * 0.1136443,
        size.height * 0.3960699);
    path_0.cubicTo(
        size.width * 0.1123787,
        size.height * 0.3981097,
        size.width * 0.1110492,
        size.height * 0.4001117,
        size.width * 0.1098164,
        size.height * 0.4021903);
    path_0.cubicTo(
        size.width * 0.1085508,
        size.height * 0.4042301,
        size.width * 0.1072205,
        size.height * 0.4062709,
        size.width * 0.1059877,
        size.height * 0.4083495);
    path_0.cubicTo(
        size.width * 0.1047230,
        size.height * 0.4103893,
        size.width * 0.1033926,
        size.height * 0.4124291,
        size.width * 0.1021598,
        size.height * 0.4145078);
    path_0.cubicTo(
        size.width * 0.1008951,
        size.height * 0.4165485,
        size.width * 0.09956475,
        size.height * 0.4185883,
        size.width * 0.09833197,
        size.height * 0.4206670);
    path_0.cubicTo(
        size.width * 0.09706721,
        size.height * 0.4227068,
        size.width * 0.09573689,
        size.height * 0.4247476,
        size.width * 0.09450410,
        size.height * 0.4268262);
    path_0.cubicTo(
        size.width * 0.09323852,
        size.height * 0.4288660,
        size.width * 0.09190902,
        size.height * 0.4308680,
        size.width * 0.09067623,
        size.height * 0.4329466);
    path_0.cubicTo(
        size.width * 0.08941066,
        size.height * 0.4349864,
        size.width * 0.08808115,
        size.height * 0.4370272,
        size.width * 0.08684836,
        size.height * 0.4391058);
    path_0.cubicTo(
        size.width * 0.08558279,
        size.height * 0.4411456,
        size.width * 0.08425246,
        size.height * 0.4431476,
        size.width * 0.08301967,
        size.height * 0.4452262);
    path_0.cubicTo(
        size.width * 0.08175492,
        size.height * 0.4472660,
        size.width * 0.08042475,
        size.height * 0.4493058,
        size.width * 0.07919197,
        size.height * 0.4513845);
    path_0.cubicTo(
        size.width * 0.07789434,
        size.height * 0.4534252,
        size.width * 0.07659672,
        size.height * 0.4554650,
        size.width * 0.07536402,
        size.height * 0.4575437);
    path_0.cubicTo(
        size.width * 0.07406639,
        size.height * 0.4595835,
        size.width * 0.07276877,
        size.height * 0.4615854,
        size.width * 0.07153598,
        size.height * 0.4636641);
    path_0.cubicTo(
        size.width * 0.07023836,
        size.height * 0.4657049,
        size.width * 0.06894082,
        size.height * 0.4677447,
        size.width * 0.06770803,
        size.height * 0.4698233);
    path_0.cubicTo(
        size.width * 0.06641041,
        size.height * 0.4718631,
        size.width * 0.06511270,
        size.height * 0.4738650,
        size.width * 0.06387992,
        size.height * 0.4759437);
    path_0.cubicTo(
        size.width * 0.06258230,
        size.height * 0.4779835,
        size.width * 0.06128475,
        size.height * 0.4800243,
        size.width * 0.06005197,
        size.height * 0.4821029);
    path_0.cubicTo(
        size.width * 0.05875434,
        size.height * 0.4841427,
        size.width * 0.05745672,
        size.height * 0.4861447,
        size.width * 0.05622402,
        size.height * 0.4882612);
    path_0.cubicTo(
        size.width * 0.05492631,
        size.height * 0.4903019,
        size.width * 0.05362877,
        size.height * 0.4923029,
        size.width * 0.05239598,
        size.height * 0.4943816);
    path_0.cubicTo(
        size.width * 0.05109836,
        size.height * 0.4964223,
        size.width * 0.04980074,
        size.height * 0.4984621,
        size.width * 0.04856803,
        size.height * 0.5005408);
    path_0.cubicTo(
        size.width * 0.04727041,
        size.height * 0.5025806,
        size.width * 0.04597270,
        size.height * 0.5045825,
        size.width * 0.04473992,
        size.height * 0.5066612);
    path_0.cubicTo(
        size.width * 0.04344230,
        size.height * 0.5087019,
        size.width * 0.04214467,
        size.height * 0.5107417,
        size.width * 0.04091197,
        size.height * 0.5128204);
    path_0.cubicTo(
        size.width * 0.03961434,
        size.height * 0.5148602,
        size.width * 0.03831672,
        size.height * 0.5169010,
        size.width * 0.03708393,
        size.height * 0.5189796);
    path_0.cubicTo(
        size.width * 0.002339926,
        size.height * 0.5734854,
        size.width * -0.01018221,
        size.height * 0.6465466,
        size.width * 0.008957787,
        size.height * 0.7164505);
    path_0.cubicTo(
        size.width * 0.02809787,
        size.height * 0.7863544,
        size.width * 0.07442328,
        size.height * 0.8367417,
        size.width * 0.1295402,
        size.height * 0.8566049);
    path_0.cubicTo(
        size.width * 0.1315836,
        size.height * 0.8574136,
        size.width * 0.1336279,
        size.height * 0.8581835,
        size.width * 0.1356713,
        size.height * 0.8589146);
    path_0.lineTo(size.width * 0.1361582, size.height * 0.8582602);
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
