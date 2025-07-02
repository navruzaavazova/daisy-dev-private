import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomPetal40 extends StatelessWidget {
  const CustomPetal40({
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
    path_0.moveTo(size.width * 0.1615200, size.height * 0.8705943);
    path_0.cubicTo(
        size.width * 0.1633010,
        size.height * 0.8712782,
        size.width * 0.1650820,
        size.height * 0.8719161,
        size.width * 0.1668630,
        size.height * 0.8725540);
    path_0.cubicTo(
        size.width * 0.1686440,
        size.height * 0.8732379,
        size.width * 0.1704250,
        size.height * 0.8738759,
        size.width * 0.1722060,
        size.height * 0.8745138);
    path_0.cubicTo(
        size.width * 0.1739870,
        size.height * 0.8751977,
        size.width * 0.1757680,
        size.height * 0.8758356,
        size.width * 0.1775490,
        size.height * 0.8764736);
    path_0.cubicTo(
        size.width * 0.1793300,
        size.height * 0.8771563,
        size.width * 0.1811110,
        size.height * 0.8777943,
        size.width * 0.1828920,
        size.height * 0.8784333);
    path_0.cubicTo(
        size.width * 0.1846730,
        size.height * 0.8791161,
        size.width * 0.1864540,
        size.height * 0.8797540,
        size.width * 0.1882350,
        size.height * 0.8803920);
    path_0.cubicTo(
        size.width * 0.1900160,
        size.height * 0.8810759,
        size.width * 0.1917970,
        size.height * 0.8817138,
        size.width * 0.1935780,
        size.height * 0.8823517);
    path_0.cubicTo(
        size.width * 0.1953590,
        size.height * 0.8830356,
        size.width * 0.1971400,
        size.height * 0.8836736,
        size.width * 0.1989210,
        size.height * 0.8843115);
    path_0.cubicTo(
        size.width * 0.2007020,
        size.height * 0.8849954,
        size.width * 0.2024830,
        size.height * 0.8856333,
        size.width * 0.2042640,
        size.height * 0.8862713);
    path_0.cubicTo(
        size.width * 0.2060450,
        size.height * 0.8869552,
        size.width * 0.2078260,
        size.height * 0.8875931,
        size.width * 0.2096070,
        size.height * 0.8882310);
    path_0.cubicTo(
        size.width * 0.2113880,
        size.height * 0.8889149,
        size.width * 0.2131690,
        size.height * 0.8895529,
        size.width * 0.2149500,
        size.height * 0.8901908);
    path_0.cubicTo(
        size.width * 0.2167310,
        size.height * 0.8908747,
        size.width * 0.2185120,
        size.height * 0.8915126,
        size.width * 0.2202930,
        size.height * 0.8921506);
    path_0.cubicTo(
        size.width * 0.2220740,
        size.height * 0.8928333,
        size.width * 0.2238550,
        size.height * 0.8934713,
        size.width * 0.2256360,
        size.height * 0.8941103);
    path_0.cubicTo(
        size.width * 0.2274170,
        size.height * 0.8947931,
        size.width * 0.2291980,
        size.height * 0.8954310,
        size.width * 0.2309790,
        size.height * 0.8960690);
    path_0.cubicTo(
        size.width * 0.2327600,
        size.height * 0.8967529,
        size.width * 0.2345410,
        size.height * 0.8973908,
        size.width * 0.2363220,
        size.height * 0.8980287);
    path_0.cubicTo(
        size.width * 0.2381030,
        size.height * 0.8987126,
        size.width * 0.2398840,
        size.height * 0.8993506,
        size.width * 0.2416650,
        size.height * 0.8999885);
    path_0.cubicTo(
        size.width * 0.2434460,
        size.height * 0.9006724,
        size.width * 0.2452270,
        size.height * 0.9013103,
        size.width * 0.2470080,
        size.height * 0.9019483);
    path_0.cubicTo(
        size.width * 0.2487890,
        size.height * 0.9026322,
        size.width * 0.2505700,
        size.height * 0.9032701,
        size.width * 0.2523510,
        size.height * 0.9039080);
    path_0.cubicTo(
        size.width * 0.2541320,
        size.height * 0.9045920,
        size.width * 0.2559130,
        size.height * 0.9052299,
        size.width * 0.2576940,
        size.height * 0.9058678);
    path_0.cubicTo(
        size.width * 0.2594750,
        size.height * 0.9065506,
        size.width * 0.2612560,
        size.height * 0.9071897,
        size.width * 0.2630370,
        size.height * 0.9078276);
    path_0.cubicTo(
        size.width * 0.2648180,
        size.height * 0.9085103,
        size.width * 0.2665990,
        size.height * 0.9091483,
        size.width * 0.2683800,
        size.height * 0.9097862);
    path_0.cubicTo(
        size.width * 0.2701610,
        size.height * 0.9104701,
        size.width * 0.2719420,
        size.height * 0.9111080,
        size.width * 0.2737230,
        size.height * 0.9117460);
    path_0.cubicTo(
        size.width * 0.2755040,
        size.height * 0.9124299,
        size.width * 0.2772850,
        size.height * 0.9130678,
        size.width * 0.2790660,
        size.height * 0.9137057);
    path_0.cubicTo(
        size.width * 0.2808470,
        size.height * 0.9143897,
        size.width * 0.2826280,
        size.height * 0.9150276,
        size.width * 0.2844090,
        size.height * 0.9156655);
    path_0.cubicTo(
        size.width * 0.2861900,
        size.height * 0.9163494,
        size.width * 0.2879710,
        size.height * 0.9169874,
        size.width * 0.2897520,
        size.height * 0.9176253);
    path_0.cubicTo(
        size.width * 0.2915330,
        size.height * 0.9183092,
        size.width * 0.2933140,
        size.height * 0.9189471,
        size.width * 0.2950950,
        size.height * 0.9195851);
    path_0.cubicTo(
        size.width * 0.2968760,
        size.height * 0.9202690,
        size.width * 0.2986570,
        size.height * 0.9209069,
        size.width * 0.3004380,
        size.height * 0.9215448);
    path_0.cubicTo(
        size.width * 0.3022190,
        size.height * 0.9222276,
        size.width * 0.3040000,
        size.height * 0.9228667,
        size.width * 0.3057810,
        size.height * 0.9235046);
    path_0.cubicTo(
        size.width * 0.3075620,
        size.height * 0.9241874,
        size.width * 0.3093430,
        size.height * 0.9248253,
        size.width * 0.3111240,
        size.height * 0.9254632);
    path_0.cubicTo(
        size.width * 0.3129050,
        size.height * 0.9261471,
        size.width * 0.3146860,
        size.height * 0.9267851,
        size.width * 0.3164670,
        size.height * 0.9274230);
    path_0.cubicTo(
        size.width * 0.3182480,
        size.height * 0.9281069,
        size.width * 0.3200290,
        size.height * 0.9287448,
        size.width * 0.3218100,
        size.height * 0.9293828);
    path_0.cubicTo(
        size.width * 0.3235910,
        size.height * 0.9300667,
        size.width * 0.3253720,
        size.height * 0.9307046,
        size.width * 0.3271530,
        size.height * 0.9313425);
    path_0.cubicTo(
        size.width * 0.3289340,
        size.height * 0.9320264,
        size.width * 0.3307150,
        size.height * 0.9326644,
        size.width * 0.3324960,
        size.height * 0.9333023);
    path_0.cubicTo(
        size.width * 0.3342770,
        size.height * 0.9339862,
        size.width * 0.3360580,
        size.height * 0.9346241,
        size.width * 0.3378390,
        size.height * 0.9352621);
    path_0.cubicTo(
        size.width * 0.3396200,
        size.height * 0.9359460,
        size.width * 0.3414010,
        size.height * 0.9365839,
        size.width * 0.3431820,
        size.height * 0.9372218);
    path_0.cubicTo(
        size.width * 0.3449630,
        size.height * 0.9379046,
        size.width * 0.3467440,
        size.height * 0.9385437,
        size.width * 0.3485250,
        size.height * 0.9391816);
    path_0.cubicTo(
        size.width * 0.3503060,
        size.height * 0.9398644,
        size.width * 0.3520870,
        size.height * 0.9405023,
        size.width * 0.3538680,
        size.height * 0.9411402);
    path_0.cubicTo(
        size.width * 0.3556490,
        size.height * 0.9418241,
        size.width * 0.3574300,
        size.height * 0.9424621,
        size.width * 0.3592110,
        size.height * 0.9431000);
    path_0.cubicTo(
        size.width * 0.3609920,
        size.height * 0.9437839,
        size.width * 0.3627730,
        size.height * 0.9444218,
        size.width * 0.3645540,
        size.height * 0.9450598);
    path_0.cubicTo(
        size.width * 0.3663350,
        size.height * 0.9457437,
        size.width * 0.3681160,
        size.height * 0.9463816,
        size.width * 0.3698970,
        size.height * 0.9470195);
    path_0.cubicTo(
        size.width * 0.3716780,
        size.height * 0.9477034,
        size.width * 0.3734590,
        size.height * 0.9483414,
        size.width * 0.3752400,
        size.height * 0.9489793);
    path_0.cubicTo(
        size.width * 0.3770210,
        size.height * 0.9496632,
        size.width * 0.3788020,
        size.height * 0.9503011,
        size.width * 0.3805830,
        size.height * 0.9509391);
    path_0.cubicTo(
        size.width * 0.3823640,
        size.height * 0.9516230,
        size.width * 0.3841450,
        size.height * 0.9522609,
        size.width * 0.3859260,
        size.height * 0.9528989);
    path_0.cubicTo(
        size.width * 0.3877070,
        size.height * 0.9535816,
        size.width * 0.3894880,
        size.height * 0.9542207,
        size.width * 0.3912690,
        size.height * 0.9548586);
    path_0.cubicTo(
        size.width * 0.3930500,
        size.height * 0.9555414,
        size.width * 0.3948310,
        size.height * 0.9561345,
        size.width * 0.3966120,
        size.height * 0.9568172);
    path_0.cubicTo(
        size.width * 0.3983930,
        size.height * 0.9575011,
        size.width * 0.4001740,
        size.height * 0.9581391,
        size.width * 0.4019550,
        size.height * 0.9587770);
    path_0.cubicTo(
        size.width * 0.4037360,
        size.height * 0.9594609,
        size.width * 0.4055170,
        size.height * 0.9600989,
        size.width * 0.4072980,
        size.height * 0.9607368);
    path_0.cubicTo(
        size.width * 0.4090790,
        size.height * 0.9614207,
        size.width * 0.4108600,
        size.height * 0.9620586,
        size.width * 0.4126410,
        size.height * 0.9626966);
    path_0.cubicTo(
        size.width * 0.4144220,
        size.height * 0.9633805,
        size.width * 0.4162030,
        size.height * 0.9640184,
        size.width * 0.4179840,
        size.height * 0.9646563);
    path_0.cubicTo(
        size.width * 0.4197650,
        size.height * 0.9653402,
        size.width * 0.4215460,
        size.height * 0.9659782,
        size.width * 0.4233270,
        size.height * 0.9666161);
    path_0.cubicTo(
        size.width * 0.5085380,
        size.height * 1.000157,
        size.width * 0.6035640,
        size.height * 1.003393,
        size.width * 0.6957800,
        size.height * 0.9688943);
    path_0.cubicTo(
        size.width * 0.9222830,
        size.height * 0.8841747,
        size.width * 1.046240,
        size.height * 0.6040402,
        size.width * 0.9726260,
        size.height * 0.3432276);
    path_0.cubicTo(
        size.width * 0.8990510,
        size.height * 0.08241563,
        size.width * 0.6557670,
        size.height * -0.06031793,
        size.width * 0.4292640,
        size.height * 0.02444713);
    path_0.cubicTo(
        size.width * 0.3370470,
        size.height * 0.05894563,
        size.width * 0.2618100,
        size.height * 0.1258920,
        size.width * 0.2100030,
        size.height * 0.2107023);
    path_0.cubicTo(
        size.width * 0.2088950,
        size.height * 0.2124345,
        size.width * 0.2077470,
        size.height * 0.2141655,
        size.width * 0.2066790,
        size.height * 0.2158977);
    path_0.cubicTo(
        size.width * 0.2055700,
        size.height * 0.2176299,
        size.width * 0.2044230,
        size.height * 0.2193609,
        size.width * 0.2033540,
        size.height * 0.2210931);
    path_0.cubicTo(
        size.width * 0.2022460,
        size.height * 0.2228253,
        size.width * 0.2010980,
        size.height * 0.2245563,
        size.width * 0.2000300,
        size.height * 0.2262885);
    path_0.cubicTo(
        size.width * 0.1989210,
        size.height * 0.2280207,
        size.width * 0.1977740,
        size.height * 0.2297517,
        size.width * 0.1967050,
        size.height * 0.2315287);
    path_0.cubicTo(
        size.width * 0.1955970,
        size.height * 0.2332609,
        size.width * 0.1944490,
        size.height * 0.2349931,
        size.width * 0.1933800,
        size.height * 0.2367241);
    path_0.cubicTo(
        size.width * 0.1922720,
        size.height * 0.2384563,
        size.width * 0.1911250,
        size.height * 0.2401885,
        size.width * 0.1900560,
        size.height * 0.2419655);
    path_0.cubicTo(
        size.width * 0.1889480,
        size.height * 0.2436977,
        size.width * 0.1878000,
        size.height * 0.2454287,
        size.width * 0.1867310,
        size.height * 0.2471609);
    path_0.cubicTo(
        size.width * 0.1856230,
        size.height * 0.2488920,
        size.width * 0.1844760,
        size.height * 0.2506241,
        size.width * 0.1834070,
        size.height * 0.2523563);
    path_0.cubicTo(
        size.width * 0.1822990,
        size.height * 0.2540874,
        size.width * 0.1811510,
        size.height * 0.2558195,
        size.width * 0.1800820,
        size.height * 0.2575506);
    path_0.cubicTo(
        size.width * 0.1789740,
        size.height * 0.2592828,
        size.width * 0.1778260,
        size.height * 0.2610149,
        size.width * 0.1767580,
        size.height * 0.2627460);
    path_0.cubicTo(
        size.width * 0.1756500,
        size.height * 0.2644782,
        size.width * 0.1745020,
        size.height * 0.2662103,
        size.width * 0.1734330,
        size.height * 0.2679414);
    path_0.cubicTo(
        size.width * 0.1723250,
        size.height * 0.2696736,
        size.width * 0.1711770,
        size.height * 0.2714057,
        size.width * 0.1701090,
        size.height * 0.2731828);
    path_0.cubicTo(
        size.width * 0.1690010,
        size.height * 0.2749149,
        size.width * 0.1678530,
        size.height * 0.2766460,
        size.width * 0.1667840,
        size.height * 0.2783782);
    path_0.cubicTo(
        size.width * 0.1656760,
        size.height * 0.2801092,
        size.width * 0.1645280,
        size.height * 0.2818414,
        size.width * 0.1634600,
        size.height * 0.2836184);
    path_0.cubicTo(
        size.width * 0.1623520,
        size.height * 0.2853506,
        size.width * 0.1612040,
        size.height * 0.2870828,
        size.width * 0.1601350,
        size.height * 0.2888138);
    path_0.cubicTo(
        size.width * 0.1590270,
        size.height * 0.2905460,
        size.width * 0.1578790,
        size.height * 0.2922770,
        size.width * 0.1568110,
        size.height * 0.2940552);
    path_0.cubicTo(
        size.width * 0.1557030,
        size.height * 0.2957862,
        size.width * 0.1545550,
        size.height * 0.2975184,
        size.width * 0.1534860,
        size.height * 0.2992506);
    path_0.cubicTo(
        size.width * 0.1523780,
        size.height * 0.3009816,
        size.width * 0.1512300,
        size.height * 0.3027138,
        size.width * 0.1501620,
        size.height * 0.3044908);
    path_0.cubicTo(
        size.width * 0.1490540,
        size.height * 0.3062230,
        size.width * 0.1479060,
        size.height * 0.3079540,
        size.width * 0.1468370,
        size.height * 0.3096862);
    path_0.cubicTo(
        size.width * 0.1457290,
        size.height * 0.3114184,
        size.width * 0.1445810,
        size.height * 0.3131494,
        size.width * 0.1435130,
        size.height * 0.3148816);
    path_0.cubicTo(
        size.width * 0.1424040,
        size.height * 0.3166138,
        size.width * 0.1412570,
        size.height * 0.3183448,
        size.width * 0.1401880,
        size.height * 0.3200770);
    path_0.cubicTo(
        size.width * 0.1390800,
        size.height * 0.3218080,
        size.width * 0.1379320,
        size.height * 0.3235402,
        size.width * 0.1368640,
        size.height * 0.3252724);
    path_0.cubicTo(
        size.width * 0.1357550,
        size.height * 0.3270034,
        size.width * 0.1346080,
        size.height * 0.3287356,
        size.width * 0.1335390,
        size.height * 0.3304678);
    path_0.cubicTo(
        size.width * 0.1324310,
        size.height * 0.3321989,
        size.width * 0.1312830,
        size.height * 0.3339310,
        size.width * 0.1302150,
        size.height * 0.3357080);
    path_0.cubicTo(
        size.width * 0.1291060,
        size.height * 0.3374402,
        size.width * 0.1279590,
        size.height * 0.3391724,
        size.width * 0.1268900,
        size.height * 0.3409494);
    path_0.cubicTo(
        size.width * 0.1257820,
        size.height * 0.3426805,
        size.width * 0.1246340,
        size.height * 0.3444126,
        size.width * 0.1235650,
        size.height * 0.3461448);
    path_0.cubicTo(
        size.width * 0.1224570,
        size.height * 0.3478759,
        size.width * 0.1213090,
        size.height * 0.3496080,
        size.width * 0.1202410,
        size.height * 0.3513851);
    path_0.cubicTo(
        size.width * 0.1191330,
        size.height * 0.3531172,
        size.width * 0.1179850,
        size.height * 0.3548483,
        size.width * 0.1169160,
        size.height * 0.3565805);
    path_0.cubicTo(
        size.width * 0.1158080,
        size.height * 0.3583126,
        size.width * 0.1146600,
        size.height * 0.3600437,
        size.width * 0.1135920,
        size.height * 0.3617759);
    path_0.cubicTo(
        size.width * 0.1124840,
        size.height * 0.3635080,
        size.width * 0.1113360,
        size.height * 0.3652391,
        size.width * 0.1102670,
        size.height * 0.3669713);
    path_0.cubicTo(
        size.width * 0.1091590,
        size.height * 0.3687034,
        size.width * 0.1080110,
        size.height * 0.3704345,
        size.width * 0.1069430,
        size.height * 0.3721667);
    path_0.cubicTo(
        size.width * 0.1058350,
        size.height * 0.3738977,
        size.width * 0.1046870,
        size.height * 0.3756299,
        size.width * 0.1036180,
        size.height * 0.3773621);
    path_0.cubicTo(
        size.width * 0.1025100,
        size.height * 0.3790931,
        size.width * 0.1013620,
        size.height * 0.3808253,
        size.width * 0.1002940,
        size.height * 0.3826023);
    path_0.cubicTo(
        size.width * 0.09918560,
        size.height * 0.3843345,
        size.width * 0.09803780,
        size.height * 0.3860655,
        size.width * 0.09696930,
        size.height * 0.3877977);
    path_0.cubicTo(
        size.width * 0.09586110,
        size.height * 0.3895299,
        size.width * 0.09471320,
        size.height * 0.3912609,
        size.width * 0.09364460,
        size.height * 0.3929931);
    path_0.cubicTo(
        size.width * 0.09253640,
        size.height * 0.3947253,
        size.width * 0.09138870,
        size.height * 0.3964563,
        size.width * 0.09032010,
        size.height * 0.3982333);
    path_0.cubicTo(
        size.width * 0.08921190,
        size.height * 0.3999655,
        size.width * 0.08806420,
        size.height * 0.4016977,
        size.width * 0.08699560,
        size.height * 0.4034287);
    path_0.cubicTo(
        size.width * 0.08588740,
        size.height * 0.4051609,
        size.width * 0.08473970,
        size.height * 0.4068931,
        size.width * 0.08367110,
        size.height * 0.4086241);
    path_0.cubicTo(
        size.width * 0.08256290,
        size.height * 0.4103563,
        size.width * 0.08141520,
        size.height * 0.4120885,
        size.width * 0.08034660,
        size.height * 0.4138195);
    path_0.cubicTo(
        size.width * 0.07923840,
        size.height * 0.4155517,
        size.width * 0.07809060,
        size.height * 0.4172839,
        size.width * 0.07702210,
        size.height * 0.4190149);
    path_0.cubicTo(
        size.width * 0.07591390,
        size.height * 0.4207471,
        size.width * 0.07476610,
        size.height * 0.4224782,
        size.width * 0.07369750,
        size.height * 0.4242103);
    path_0.cubicTo(
        size.width * 0.07258940,
        size.height * 0.4259425,
        size.width * 0.07144160,
        size.height * 0.4276736,
        size.width * 0.07037300,
        size.height * 0.4294517);
    path_0.cubicTo(
        size.width * 0.06926490,
        size.height * 0.4311828,
        size.width * 0.06811710,
        size.height * 0.4329149,
        size.width * 0.06704850,
        size.height * 0.4346460);
    path_0.cubicTo(
        size.width * 0.06594030,
        size.height * 0.4363782,
        size.width * 0.06479250,
        size.height * 0.4381103,
        size.width * 0.06372390,
        size.height * 0.4398874);
    path_0.cubicTo(
        size.width * 0.06261570,
        size.height * 0.4416195,
        size.width * 0.06146800,
        size.height * 0.4433506,
        size.width * 0.06039940,
        size.height * 0.4450828);
    path_0.cubicTo(
        size.width * 0.05929120,
        size.height * 0.4468149,
        size.width * 0.05814350,
        size.height * 0.4485460,
        size.width * 0.05707490,
        size.height * 0.4503230);
    path_0.cubicTo(
        size.width * 0.05596670,
        size.height * 0.4520552,
        size.width * 0.05481890,
        size.height * 0.4537874,
        size.width * 0.05375030,
        size.height * 0.4555184);
    path_0.cubicTo(
        size.width * 0.05264220,
        size.height * 0.4572506,
        size.width * 0.05149440,
        size.height * 0.4589828,
        size.width * 0.05042580,
        size.height * 0.4607598);
    path_0.cubicTo(
        size.width * 0.04931770,
        size.height * 0.4624908,
        size.width * 0.04816990,
        size.height * 0.4642230,
        size.width * 0.04710130,
        size.height * 0.4659552);
    path_0.cubicTo(
        size.width * 0.04599310,
        size.height * 0.4676862,
        size.width * 0.04484540,
        size.height * 0.4694184,
        size.width * 0.04377680,
        size.height * 0.4711954);
    path_0.cubicTo(
        size.width * 0.002497250,
        size.height * 0.5354529,
        size.width * -0.01214660,
        size.height * 0.6209471,
        size.width * 0.01092720,
        size.height * 0.7027506);
    path_0.cubicTo(
        size.width * 0.03400100,
        size.height * 0.7845529,
        size.width * 0.08948900,
        size.height * 0.8437977,
        size.width * 0.1557030,
        size.height * 0.8678598);
    path_0.cubicTo(
        size.width * 0.1574840,
        size.height * 0.8685437,
        size.width * 0.1592650,
        size.height * 0.8691816,
        size.width * 0.1610460,
        size.height * 0.8698195);
    path_0.lineTo(size.width * 0.1615200, size.height * 0.8705943);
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
