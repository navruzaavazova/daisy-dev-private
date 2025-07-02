import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomPetal60 extends StatelessWidget {
  const CustomPetal60({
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
    path_0.moveTo(size.width * 0.1471342, size.height * 0.8642684);
    path_0.cubicTo(
        size.width * 0.1490604,
        size.height * 0.8650200,
        size.width * 0.1509856,
        size.height * 0.8657295,
        size.width * 0.1529108,
        size.height * 0.8663968);
    path_0.cubicTo(
        size.width * 0.1548360,
        size.height * 0.8671484,
        size.width * 0.1567613,
        size.height * 0.8678579,
        size.width * 0.1587225,
        size.height * 0.8685253);
    path_0.cubicTo(
        size.width * 0.1606477,
        size.height * 0.8692768,
        size.width * 0.1625739,
        size.height * 0.8699442,
        size.width * 0.1644991,
        size.height * 0.8706537);
    path_0.cubicTo(
        size.width * 0.1664243,
        size.height * 0.8714053,
        size.width * 0.1683495,
        size.height * 0.8720726,
        size.width * 0.1702748,
        size.height * 0.8727821);
    path_0.cubicTo(
        size.width * 0.1722009,
        size.height * 0.8735337,
        size.width * 0.1741261,
        size.height * 0.8742011,
        size.width * 0.1760874,
        size.height * 0.8749105);
    path_0.cubicTo(
        size.width * 0.1780126,
        size.height * 0.8756621,
        size.width * 0.1799378,
        size.height * 0.8763295,
        size.width * 0.1818631,
        size.height * 0.8770389);
    path_0.cubicTo(
        size.width * 0.1837883,
        size.height * 0.8777905,
        size.width * 0.1857135,
        size.height * 0.8784579,
        size.width * 0.1876748,
        size.height * 0.8791674);
    path_0.cubicTo(
        size.width * 0.1896000,
        size.height * 0.8799189,
        size.width * 0.1915261,
        size.height * 0.8805863,
        size.width * 0.1934514,
        size.height * 0.8812958);
    path_0.cubicTo(
        size.width * 0.1953766,
        size.height * 0.8820474,
        size.width * 0.1973018,
        size.height * 0.8827147,
        size.width * 0.1992631,
        size.height * 0.8834253);
    path_0.cubicTo(
        size.width * 0.2011883,
        size.height * 0.8841758,
        size.width * 0.2031135,
        size.height * 0.8848432,
        size.width * 0.2050396,
        size.height * 0.8855526);
    path_0.cubicTo(
        size.width * 0.2069649,
        size.height * 0.8863042,
        size.width * 0.2088901,
        size.height * 0.8869726,
        size.width * 0.2108514,
        size.height * 0.8876821);
    path_0.cubicTo(
        size.width * 0.2127766,
        size.height * 0.8884326,
        size.width * 0.2147018,
        size.height * 0.8891011,
        size.width * 0.2166270,
        size.height * 0.8898105);
    path_0.cubicTo(
        size.width * 0.2185532,
        size.height * 0.8905611,
        size.width * 0.2204784,
        size.height * 0.8912295,
        size.width * 0.2224036,
        size.height * 0.8919389);
    path_0.cubicTo(
        size.width * 0.2243288,
        size.height * 0.8926895,
        size.width * 0.2262541,
        size.height * 0.8933579,
        size.width * 0.2281793,
        size.height * 0.8940674);
    path_0.cubicTo(
        size.width * 0.2301054,
        size.height * 0.8948179,
        size.width * 0.2320306,
        size.height * 0.8954863,
        size.width * 0.2339559,
        size.height * 0.8961958);
    path_0.cubicTo(
        size.width * 0.2358811,
        size.height * 0.8969474,
        size.width * 0.2378063,
        size.height * 0.8976147,
        size.width * 0.2397324,
        size.height * 0.8983242);
    path_0.cubicTo(
        size.width * 0.2416577,
        size.height * 0.8990747,
        size.width * 0.2435829,
        size.height * 0.8997432,
        size.width * 0.2455441,
        size.height * 0.9004526);
    path_0.cubicTo(
        size.width * 0.2474694,
        size.height * 0.9012042,
        size.width * 0.2493946,
        size.height * 0.9018716,
        size.width * 0.2513198,
        size.height * 0.9025811);
    path_0.cubicTo(
        size.width * 0.2532459,
        size.height * 0.9033326,
        size.width * 0.2551712,
        size.height * 0.9040000,
        size.width * 0.2571324,
        size.height * 0.9047095);
    path_0.cubicTo(
        size.width * 0.2590577,
        size.height * 0.9054611,
        size.width * 0.2609829,
        size.height * 0.9061284,
        size.width * 0.2629081,
        size.height * 0.9068379);
    path_0.cubicTo(
        size.width * 0.2648333,
        size.height * 0.9075895,
        size.width * 0.2667595,
        size.height * 0.9082568,
        size.width * 0.2687198,
        size.height * 0.9089663);
    path_0.cubicTo(
        size.width * 0.2706450,
        size.height * 0.9097179,
        size.width * 0.2725712,
        size.height * 0.9103853,
        size.width * 0.2744964,
        size.height * 0.9110947);
    path_0.cubicTo(
        size.width * 0.2764216,
        size.height * 0.9118463,
        size.width * 0.2783468,
        size.height * 0.9125137,
        size.width * 0.2802721,
        size.height * 0.9132232);
    path_0.cubicTo(
        size.width * 0.2821982,
        size.height * 0.9139747,
        size.width * 0.2841234,
        size.height * 0.9146421,
        size.width * 0.2860486,
        size.height * 0.9153516);
    path_0.cubicTo(
        size.width * 0.2879739,
        size.height * 0.9161032,
        size.width * 0.2898991,
        size.height * 0.9167705,
        size.width * 0.2918252,
        size.height * 0.9174800);
    path_0.cubicTo(
        size.width * 0.2937505,
        size.height * 0.9182316,
        size.width * 0.2956757,
        size.height * 0.9188989,
        size.width * 0.2976009,
        size.height * 0.9196084);
    path_0.cubicTo(
        size.width * 0.2995270,
        size.height * 0.9203600,
        size.width * 0.3014523,
        size.height * 0.9210284,
        size.width * 0.3033775,
        size.height * 0.9217379);
    path_0.cubicTo(
        size.width * 0.3053027,
        size.height * 0.9224884,
        size.width * 0.3072279,
        size.height * 0.9231568,
        size.width * 0.3091532,
        size.height * 0.9238663);
    path_0.cubicTo(
        size.width * 0.3110793,
        size.height * 0.9246168,
        size.width * 0.3130045,
        size.height * 0.9252853,
        size.width * 0.3149297,
        size.height * 0.9259947);
    path_0.cubicTo(
        size.width * 0.3168550,
        size.height * 0.9267453,
        size.width * 0.3187802,
        size.height * 0.9274137,
        size.width * 0.3207414,
        size.height * 0.9281232);
    path_0.cubicTo(
        size.width * 0.3226667,
        size.height * 0.9288737,
        size.width * 0.3245928,
        size.height * 0.9295421,
        size.width * 0.3265180,
        size.height * 0.9302516);
    path_0.cubicTo(
        size.width * 0.3284432,
        size.height * 0.9310021,
        size.width * 0.3303685,
        size.height * 0.9316705,
        size.width * 0.3323297,
        size.height * 0.9323800);
    path_0.cubicTo(
        size.width * 0.3342550,
        size.height * 0.9331305,
        size.width * 0.3361802,
        size.height * 0.9337989,
        size.width * 0.3381063,
        size.height * 0.9345084);
    path_0.cubicTo(
        size.width * 0.3400315,
        size.height * 0.9352600,
        size.width * 0.3419568,
        size.height * 0.9359274,
        size.width * 0.3439180,
        size.height * 0.9366368);
    path_0.cubicTo(
        size.width * 0.3458432,
        size.height * 0.9373884,
        size.width * 0.3477685,
        size.height * 0.9380558,
        size.width * 0.3496937,
        size.height * 0.9387653);
    path_0.cubicTo(
        size.width * 0.3516198,
        size.height * 0.9395168,
        size.width * 0.3535450,
        size.height * 0.9401842,
        size.width * 0.3554703,
        size.height * 0.9408937);
    path_0.cubicTo(
        size.width * 0.3573955,
        size.height * 0.9416453,
        size.width * 0.3593207,
        size.height * 0.9423126,
        size.width * 0.3612459,
        size.height * 0.9430221);
    path_0.cubicTo(
        size.width * 0.3631721,
        size.height * 0.9437737,
        size.width * 0.3650973,
        size.height * 0.9444411,
        size.width * 0.3670586,
        size.height * 0.9451505);
    path_0.cubicTo(
        size.width * 0.3689838,
        size.height * 0.9459021,
        size.width * 0.3709090,
        size.height * 0.9465695,
        size.width * 0.3728342,
        size.height * 0.9472789);
    path_0.cubicTo(
        size.width * 0.3747595,
        size.height * 0.9480305,
        size.width * 0.3766856,
        size.height * 0.9486979,
        size.width * 0.3786108,
        size.height * 0.9494074);
    path_0.cubicTo(
        size.width * 0.3805360,
        size.height * 0.9501589,
        size.width * 0.3824613,
        size.height * 0.9508263,
        size.width * 0.3843865,
        size.height * 0.9515358);
    path_0.cubicTo(
        size.width * 0.3863126,
        size.height * 0.9522874,
        size.width * 0.3882378,
        size.height * 0.9529547,
        size.width * 0.3901991,
        size.height * 0.9536642);
    path_0.cubicTo(
        size.width * 0.3921243,
        size.height * 0.9544158,
        size.width * 0.3940495,
        size.height * 0.9550832,
        size.width * 0.3959748,
        size.height * 0.9557926);
    path_0.cubicTo(
        size.width * 0.3979000,
        size.height * 0.9565442,
        size.width * 0.3998252,
        size.height * 0.9572126,
        size.width * 0.4017514,
        size.height * 0.9579221);
    path_0.cubicTo(
        size.width * 0.4036766,
        size.height * 0.9586726,
        size.width * 0.4056378,
        size.height * 0.9593411,
        size.width * 0.4075631,
        size.height * 0.9600505);
    path_0.cubicTo(
        size.width * 0.4094883,
        size.height * 0.9608011,
        size.width * 0.4114135,
        size.height * 0.9614695,
        size.width * 0.4133387,
        size.height * 0.9621789);
    path_0.cubicTo(
        size.width * 0.4152649,
        size.height * 0.9629295,
        size.width * 0.4171901,
        size.height * 0.9635979,
        size.width * 0.4191153,
        size.height * 0.9643074);
    path_0.cubicTo(
        size.width * 0.4210405,
        size.height * 0.9650579,
        size.width * 0.4229658,
        size.height * 0.9657263,
        size.width * 0.4248919,
        size.height * 0.9664358);
    path_0.cubicTo(
        size.width * 0.4268171,
        size.height * 0.9671863,
        size.width * 0.4287423,
        size.height * 0.9678547,
        size.width * 0.4306676,
        size.height * 0.9685642);
    path_0.cubicTo(
        size.width * 0.5145649,
        size.height * 1.002036,
        size.width * 0.6080541,
        size.height * 1.005207,
        size.width * 0.6988333,
        size.height * 0.9706926);
    path_0.cubicTo(
        size.width * 0.9220721,
        size.height * 0.8858032,
        size.width * 1.044225,
        size.height * 0.6051358,
        size.width * 0.9717027,
        size.height * 0.3438758);
    path_0.cubicTo(
        size.width * 0.8991820,
        size.height * 0.08257295,
        size.width * 0.6593982,
        size.height * -0.06041105,
        size.width * 0.4361946,
        size.height * 0.02447789);
    path_0.cubicTo(
        size.width * 0.3454153,
        size.height * 0.05899263,
        size.width * 0.2713586,
        size.height * 0.1258937,
        size.width * 0.2203000,
        size.height * 0.2106989);
    path_0.cubicTo(
        size.width * 0.2191234,
        size.height * 0.2126189,
        size.width * 0.2178396,
        size.height * 0.2144968,
        size.width * 0.2166991,
        size.height * 0.2164168);
    path_0.cubicTo(
        size.width * 0.2155216,
        size.height * 0.2183368,
        size.width * 0.2142739,
        size.height * 0.2201726,
        size.width * 0.2130973,
        size.height * 0.2221347);
    path_0.cubicTo(
        size.width * 0.2119207,
        size.height * 0.2240547,
        size.width * 0.2106369,
        size.height * 0.2259326,
        size.width * 0.2094964,
        size.height * 0.2278526);
    path_0.cubicTo(
        size.width * 0.2083198,
        size.height * 0.2297716,
        size.width * 0.2070712,
        size.height * 0.2316505,
        size.width * 0.2058946,
        size.height * 0.2335695);
    path_0.cubicTo(
        size.width * 0.2047180,
        size.height * 0.2354895,
        size.width * 0.2034342,
        size.height * 0.2373674,
        size.width * 0.2022937,
        size.height * 0.2392874);
    path_0.cubicTo(
        size.width * 0.2011171,
        size.height * 0.2412074,
        size.width * 0.1998333,
        size.height * 0.2430853,
        size.width * 0.1986928,
        size.height * 0.2450053);
    path_0.cubicTo(
        size.width * 0.1975162,
        size.height * 0.2469253,
        size.width * 0.1962685,
        size.height * 0.2488032,
        size.width * 0.1950910,
        size.height * 0.2507232);
    path_0.cubicTo(
        size.width * 0.1939144,
        size.height * 0.2526432,
        size.width * 0.1926315,
        size.height * 0.2545211,
        size.width * 0.1914901,
        size.height * 0.2564411);
    path_0.cubicTo(
        size.width * 0.1903135,
        size.height * 0.2583600,
        size.width * 0.1890297,
        size.height * 0.2602389,
        size.width * 0.1878892,
        size.height * 0.2621579);
    path_0.cubicTo(
        size.width * 0.1867126,
        size.height * 0.2640779,
        size.width * 0.1854640,
        size.height * 0.2659558,
        size.width * 0.1842874,
        size.height * 0.2678758);
    path_0.cubicTo(
        size.width * 0.1831108,
        size.height * 0.2697958,
        size.width * 0.1818631,
        size.height * 0.2716737,
        size.width * 0.1806865,
        size.height * 0.2735937);
    path_0.cubicTo(
        size.width * 0.1795099,
        size.height * 0.2755137,
        size.width * 0.1782261,
        size.height * 0.2773916,
        size.width * 0.1770856,
        size.height * 0.2793116);
    path_0.cubicTo(
        size.width * 0.1759081,
        size.height * 0.2812316,
        size.width * 0.1746604,
        size.height * 0.2830674,
        size.width * 0.1734838,
        size.height * 0.2850295);
    path_0.cubicTo(
        size.width * 0.1723072,
        size.height * 0.2869484,
        size.width * 0.1710234,
        size.height * 0.2888274,
        size.width * 0.1698829,
        size.height * 0.2907463);
    path_0.cubicTo(
        size.width * 0.1687063,
        size.height * 0.2926663,
        size.width * 0.1674586,
        size.height * 0.2945442,
        size.width * 0.1662820,
        size.height * 0.2964642);
    path_0.cubicTo(
        size.width * 0.1650694,
        size.height * 0.2983842,
        size.width * 0.1638216,
        size.height * 0.3002621,
        size.width * 0.1626802,
        size.height * 0.3021821);
    path_0.cubicTo(
        size.width * 0.1615036,
        size.height * 0.3041021,
        size.width * 0.1602559,
        size.height * 0.3059800,
        size.width * 0.1590793,
        size.height * 0.3079000);
    path_0.cubicTo(
        size.width * 0.1578667,
        size.height * 0.3098200,
        size.width * 0.1566189,
        size.height * 0.3116979,
        size.width * 0.1554784,
        size.height * 0.3136179);
    path_0.cubicTo(
        size.width * 0.1542658,
        size.height * 0.3155379,
        size.width * 0.1530180,
        size.height * 0.3174158,
        size.width * 0.1518766,
        size.height * 0.3193358);
    path_0.cubicTo(
        size.width * 0.1507000,
        size.height * 0.3212547,
        size.width * 0.1494523,
        size.height * 0.3230916,
        size.width * 0.1482757,
        size.height * 0.3250526);
    path_0.cubicTo(
        size.width * 0.1470631,
        size.height * 0.3269726,
        size.width * 0.1458153,
        size.height * 0.3288505,
        size.width * 0.1446748,
        size.height * 0.3307705);
    path_0.cubicTo(
        size.width * 0.1434622,
        size.height * 0.3326905,
        size.width * 0.1422144,
        size.height * 0.3345684,
        size.width * 0.1410730,
        size.height * 0.3364884);
    path_0.cubicTo(
        size.width * 0.1398613,
        size.height * 0.3384084,
        size.width * 0.1386486,
        size.height * 0.3402863,
        size.width * 0.1374721,
        size.height * 0.3422063);
    path_0.cubicTo(
        size.width * 0.1362595,
        size.height * 0.3441253,
        size.width * 0.1350117,
        size.height * 0.3460042,
        size.width * 0.1338712,
        size.height * 0.3479242);
    path_0.cubicTo(
        size.width * 0.1326586,
        size.height * 0.3498432,
        size.width * 0.1314459,
        size.height * 0.3516800,
        size.width * 0.1302694,
        size.height * 0.3536411);
    path_0.cubicTo(
        size.width * 0.1290568,
        size.height * 0.3555611,
        size.width * 0.1278090,
        size.height * 0.3574389,
        size.width * 0.1266685,
        size.height * 0.3593589);
    path_0.cubicTo(
        size.width * 0.1254559,
        size.height * 0.3612789,
        size.width * 0.1242441,
        size.height * 0.3631568,
        size.width * 0.1230667,
        size.height * 0.3650768);
    path_0.cubicTo(
        size.width * 0.1218550,
        size.height * 0.3669968,
        size.width * 0.1206423,
        size.height * 0.3688747,
        size.width * 0.1194658,
        size.height * 0.3707947);
    path_0.cubicTo(
        size.width * 0.1182532,
        size.height * 0.3727137,
        size.width * 0.1170054,
        size.height * 0.3745926,
        size.width * 0.1158649,
        size.height * 0.3765116);
    path_0.cubicTo(
        size.width * 0.1146523,
        size.height * 0.3784316,
        size.width * 0.1134045,
        size.height * 0.3803105,
        size.width * 0.1122631,
        size.height * 0.3822295);
    path_0.cubicTo(
        size.width * 0.1110514,
        size.height * 0.3841495,
        size.width * 0.1098036,
        size.height * 0.3860274,
        size.width * 0.1086622,
        size.height * 0.3879474);
    path_0.cubicTo(
        size.width * 0.1074495,
        size.height * 0.3898674,
        size.width * 0.1062378,
        size.height * 0.3917453,
        size.width * 0.1050613,
        size.height * 0.3936653);
    path_0.cubicTo(
        size.width * 0.1038486,
        size.height * 0.3955853,
        size.width * 0.1026009,
        size.height * 0.3974632,
        size.width * 0.1014595,
        size.height * 0.3993832);
    path_0.cubicTo(
        size.width * 0.1002477,
        size.height * 0.4013032,
        size.width * 0.09903514,
        size.height * 0.4031389,
        size.width * 0.09785856,
        size.height * 0.4051011);
    path_0.cubicTo(
        size.width * 0.09664595,
        size.height * 0.4070200,
        size.width * 0.09539820,
        size.height * 0.4088979,
        size.width * 0.09425766,
        size.height * 0.4108179);
    path_0.cubicTo(
        size.width * 0.09304505,
        size.height * 0.4127379,
        size.width * 0.09179730,
        size.height * 0.4146158,
        size.width * 0.09065586,
        size.height * 0.4165358);
    path_0.cubicTo(
        size.width * 0.08944378,
        size.height * 0.4184558,
        size.width * 0.08819595,
        size.height * 0.4203337,
        size.width * 0.08705495,
        size.height * 0.4222537);
    path_0.cubicTo(
        size.width * 0.08584261,
        size.height * 0.4241737,
        size.width * 0.08463027,
        size.height * 0.4260516,
        size.width * 0.08345369,
        size.height * 0.4279716);
    path_0.cubicTo(
        size.width * 0.08224135,
        size.height * 0.4298916,
        size.width * 0.08099342,
        size.height * 0.4317695,
        size.width * 0.07985243,
        size.height * 0.4336895);
    path_0.cubicTo(
        size.width * 0.07864018,
        size.height * 0.4356084,
        size.width * 0.07739225,
        size.height * 0.4374863,
        size.width * 0.07625126,
        size.height * 0.4394063);
    path_0.cubicTo(
        size.width * 0.07503901,
        size.height * 0.4413263,
        size.width * 0.07379099,
        size.height * 0.4432042,
        size.width * 0.07265000,
        size.height * 0.4451242);
    path_0.cubicTo(
        size.width * 0.07143775,
        size.height * 0.4470442,
        size.width * 0.07018973,
        size.height * 0.4489221,
        size.width * 0.06904883,
        size.height * 0.4508421);
    path_0.cubicTo(
        size.width * 0.06783649,
        size.height * 0.4527621,
        size.width * 0.06658865,
        size.height * 0.4546400,
        size.width * 0.06544766,
        size.height * 0.4565600);
    path_0.cubicTo(
        size.width * 0.06423541,
        size.height * 0.4584800,
        size.width * 0.06302306,
        size.height * 0.4603579,
        size.width * 0.06184640,
        size.height * 0.4622779);
    path_0.cubicTo(
        size.width * 0.06063414,
        size.height * 0.4641968,
        size.width * 0.05938613,
        size.height * 0.4660758,
        size.width * 0.05824514,
        size.height * 0.4679947);
    path_0.cubicTo(
        size.width * 0.05703288,
        size.height * 0.4699147,
        size.width * 0.05578495,
        size.height * 0.4717926,
        size.width * 0.05464405,
        size.height * 0.4737126);
    path_0.cubicTo(
        size.width * 0.05343171,
        size.height * 0.4756326,
        size.width * 0.05218378,
        size.height * 0.4775105,
        size.width * 0.05104279,
        size.height * 0.4794305);
    path_0.cubicTo(
        size.width * 0.04983045,
        size.height * 0.4813505,
        size.width * 0.04858252,
        size.height * 0.4832284,
        size.width * 0.04744153,
        size.height * 0.4851484);
    path_0.cubicTo(
        size.width * 0.04622919,
        size.height * 0.4870263,
        size.width * 0.04501703,
        size.height * 0.4889042,
        size.width * 0.04384036,
        size.height * 0.4908663);
    path_0.cubicTo(
        size.width * 0.04262811,
        size.height * 0.4927853,
        size.width * 0.04138009,
        size.height * 0.4946642,
        size.width * 0.04023910,
        size.height * 0.4965832);
    path_0.cubicTo(
        size.width * 0.002444198,
        size.height * 0.5555968,
        size.width * -0.01110486,
        size.height * 0.6344337,
        size.width * 0.009860631,
        size.height * 0.7098905);
    path_0.cubicTo(
        size.width * 0.03079045,
        size.height * 0.7853474,
        size.width * 0.08135000,
        size.height * 0.8398116,
        size.width * 0.1415369,
        size.height * 0.8615558);
    path_0.cubicTo(
        size.width * 0.1434622,
        size.height * 0.8623063,
        size.width * 0.1453874,
        size.height * 0.8630158,
        size.width * 0.1473486,
        size.height * 0.8636842);
    path_0.lineTo(size.width * 0.1471342, size.height * 0.8642684);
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
