import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomPetal20 extends StatelessWidget {
  const CustomPetal20({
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
          height: side * 0.90,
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
          height: side * 0.90,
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
    path_0.moveTo(size.width * 0.1779157, size.height * 0.8766089);
    path_0.cubicTo(
        size.width * 0.1795169,
        size.height * 0.8772114,
        size.width * 0.1811180,
        size.height * 0.8777633,
        size.width * 0.1827180,
        size.height * 0.8783658);
    path_0.cubicTo(
        size.width * 0.1843191,
        size.height * 0.8789684,
        size.width * 0.1859652,
        size.height * 0.8795203,
        size.width * 0.1875652,
        size.height * 0.8801228);
    path_0.cubicTo(
        size.width * 0.1891663,
        size.height * 0.8807241,
        size.width * 0.1907674,
        size.height * 0.8812772,
        size.width * 0.1923685,
        size.height * 0.8818785);
    path_0.cubicTo(
        size.width * 0.1939685,
        size.height * 0.8824810,
        size.width * 0.1955697,
        size.height * 0.8830329,
        size.width * 0.1972157,
        size.height * 0.8836354);
    path_0.cubicTo(
        size.width * 0.1988157,
        size.height * 0.8842380,
        size.width * 0.2004169,
        size.height * 0.8847899,
        size.width * 0.2020629,
        size.height * 0.8853924);
    path_0.cubicTo(
        size.width * 0.2036640,
        size.height * 0.8859949,
        size.width * 0.2052640,
        size.height * 0.8865468,
        size.width * 0.2068652,
        size.height * 0.8871494);
    path_0.cubicTo(
        size.width * 0.2084663,
        size.height * 0.8877506,
        size.width * 0.2100674,
        size.height * 0.8883025,
        size.width * 0.2117124,
        size.height * 0.8889051);
    path_0.cubicTo(
        size.width * 0.2133135,
        size.height * 0.8895076,
        size.width * 0.2149146,
        size.height * 0.8900595,
        size.width * 0.2165596,
        size.height * 0.8906620);
    path_0.cubicTo(
        size.width * 0.2181607,
        size.height * 0.8912646,
        size.width * 0.2197618,
        size.height * 0.8918165,
        size.width * 0.2214067,
        size.height * 0.8924190);
    path_0.cubicTo(
        size.width * 0.2230079,
        size.height * 0.8930203,
        size.width * 0.2246090,
        size.height * 0.8935722,
        size.width * 0.2262090,
        size.height * 0.8941747);
    path_0.cubicTo(
        size.width * 0.2278101,
        size.height * 0.8947772,
        size.width * 0.2294551,
        size.height * 0.8953291,
        size.width * 0.2310562,
        size.height * 0.8959316);
    path_0.cubicTo(
        size.width * 0.2326573,
        size.height * 0.8965342,
        size.width * 0.2342584,
        size.height * 0.8970861,
        size.width * 0.2359034,
        size.height * 0.8976886);
    path_0.cubicTo(
        size.width * 0.2375045,
        size.height * 0.8982899,
        size.width * 0.2391056,
        size.height * 0.8988418,
        size.width * 0.2407067,
        size.height * 0.8994443);
    path_0.cubicTo(
        size.width * 0.2423079,
        size.height * 0.9000468,
        size.width * 0.2439079,
        size.height * 0.9005987,
        size.width * 0.2455539,
        size.height * 0.9012013);
    path_0.cubicTo(
        size.width * 0.2471539,
        size.height * 0.9018038,
        size.width * 0.2487551,
        size.height * 0.9023557,
        size.width * 0.2504011,
        size.height * 0.9029582);
    path_0.cubicTo(
        size.width * 0.2520011,
        size.height * 0.9035595,
        size.width * 0.2536022,
        size.height * 0.9041127,
        size.width * 0.2552472,
        size.height * 0.9047139);
    path_0.cubicTo(
        size.width * 0.2568483,
        size.height * 0.9053165,
        size.width * 0.2584494,
        size.height * 0.9058684,
        size.width * 0.2600955,
        size.height * 0.9064709);
    path_0.cubicTo(
        size.width * 0.2616955,
        size.height * 0.9070734,
        size.width * 0.2632966,
        size.height * 0.9076253,
        size.width * 0.2649427,
        size.height * 0.9082278);
    path_0.cubicTo(
        size.width * 0.2665427,
        size.height * 0.9088291,
        size.width * 0.2681438,
        size.height * 0.9093823,
        size.width * 0.2697449,
        size.height * 0.9099835);
    path_0.cubicTo(
        size.width * 0.2713461,
        size.height * 0.9105861,
        size.width * 0.2729910,
        size.height * 0.9111380,
        size.width * 0.2745921,
        size.height * 0.9117405);
    path_0.cubicTo(
        size.width * 0.2761933,
        size.height * 0.9123430,
        size.width * 0.2777944,
        size.height * 0.9128949,
        size.width * 0.2793944,
        size.height * 0.9134975);
    path_0.cubicTo(
        size.width * 0.2809955,
        size.height * 0.9141000,
        size.width * 0.2826404,
        size.height * 0.9146519,
        size.width * 0.2842416,
        size.height * 0.9152532);
    path_0.cubicTo(
        size.width * 0.2858427,
        size.height * 0.9158557,
        size.width * 0.2874438,
        size.height * 0.9164076,
        size.width * 0.2890449,
        size.height * 0.9170101);
    path_0.cubicTo(
        size.width * 0.2906461,
        size.height * 0.9176127,
        size.width * 0.2922461,
        size.height * 0.9181646,
        size.width * 0.2938921,
        size.height * 0.9187671);
    path_0.cubicTo(
        size.width * 0.2954921,
        size.height * 0.9193696,
        size.width * 0.2970933,
        size.height * 0.9199215,
        size.width * 0.2986944,
        size.height * 0.9205241);
    path_0.cubicTo(
        size.width * 0.3002955,
        size.height * 0.9211253,
        size.width * 0.3019404,
        size.height * 0.9216772,
        size.width * 0.3035416,
        size.height * 0.9222797);
    path_0.cubicTo(
        size.width * 0.3051427,
        size.height * 0.9228823,
        size.width * 0.3067427,
        size.height * 0.9234342,
        size.width * 0.3083438,
        size.height * 0.9240367);
    path_0.cubicTo(
        size.width * 0.3099449,
        size.height * 0.9246392,
        size.width * 0.3115910,
        size.height * 0.9251911,
        size.width * 0.3131910,
        size.height * 0.9257937);
    path_0.cubicTo(
        size.width * 0.3147921,
        size.height * 0.9263949,
        size.width * 0.3163933,
        size.height * 0.9269481,
        size.width * 0.3179944,
        size.height * 0.9275494);
    path_0.cubicTo(
        size.width * 0.3195955,
        size.height * 0.9281519,
        size.width * 0.3212404,
        size.height * 0.9287038,
        size.width * 0.3228416,
        size.height * 0.9293063);
    path_0.cubicTo(
        size.width * 0.3244416,
        size.height * 0.9299089,
        size.width * 0.3260427,
        size.height * 0.9304608,
        size.width * 0.3276438,
        size.height * 0.9310633);
    path_0.cubicTo(
        size.width * 0.3292449,
        size.height * 0.9316646,
        size.width * 0.3308899,
        size.height * 0.9322165,
        size.width * 0.3324910,
        size.height * 0.9328190);
    path_0.cubicTo(
        size.width * 0.3340921,
        size.height * 0.9334215,
        size.width * 0.3356933,
        size.height * 0.9339734,
        size.width * 0.3372933,
        size.height * 0.9345759);
    path_0.cubicTo(
        size.width * 0.3388944,
        size.height * 0.9351785,
        size.width * 0.3404955,
        size.height * 0.9357304,
        size.width * 0.3421416,
        size.height * 0.9363329);
    path_0.cubicTo(
        size.width * 0.3437416,
        size.height * 0.9369342,
        size.width * 0.3453427,
        size.height * 0.9374873,
        size.width * 0.3469876,
        size.height * 0.9380886);
    path_0.cubicTo(
        size.width * 0.3485888,
        size.height * 0.9386911,
        size.width * 0.3501899,
        size.height * 0.9392430,
        size.width * 0.3517910,
        size.height * 0.9398456);
    path_0.cubicTo(
        size.width * 0.3533921,
        size.height * 0.9404481,
        size.width * 0.3549921,
        size.height * 0.9410000,
        size.width * 0.3566382,
        size.height * 0.9416025);
    path_0.cubicTo(
        size.width * 0.3582393,
        size.height * 0.9422051,
        size.width * 0.3598843,
        size.height * 0.9427570,
        size.width * 0.3614854,
        size.height * 0.9433582);
    path_0.cubicTo(
        size.width * 0.3630865,
        size.height * 0.9439608,
        size.width * 0.3646865,
        size.height * 0.9445127,
        size.width * 0.3662876,
        size.height * 0.9451152);
    path_0.cubicTo(
        size.width * 0.3678888,
        size.height * 0.9457177,
        size.width * 0.3694899,
        size.height * 0.9462696,
        size.width * 0.3711348,
        size.height * 0.9468722);
    path_0.cubicTo(
        size.width * 0.3727360,
        size.height * 0.9474747,
        size.width * 0.3743809,
        size.height * 0.9480266,
        size.width * 0.3759820,
        size.height * 0.9486291);
    path_0.cubicTo(
        size.width * 0.3775831,
        size.height * 0.9492304,
        size.width * 0.3791843,
        size.height * 0.9497823,
        size.width * 0.3807854,
        size.height * 0.9503848);
    path_0.cubicTo(
        size.width * 0.3823854,
        size.height * 0.9509873,
        size.width * 0.3840315,
        size.height * 0.9515392,
        size.width * 0.3856315,
        size.height * 0.9521418);
    path_0.cubicTo(
        size.width * 0.3872326,
        size.height * 0.9527443,
        size.width * 0.3888337,
        size.height * 0.9532962,
        size.width * 0.3904787,
        size.height * 0.9538987);
    path_0.cubicTo(
        size.width * 0.3920798,
        size.height * 0.9545000,
        size.width * 0.3936809,
        size.height * 0.9550532,
        size.width * 0.3952820,
        size.height * 0.9556544);
    path_0.cubicTo(
        size.width * 0.3968831,
        size.height * 0.9562570,
        size.width * 0.3985281,
        size.height * 0.9568089,
        size.width * 0.4001292,
        size.height * 0.9574114);
    path_0.cubicTo(
        size.width * 0.4017303,
        size.height * 0.9580139,
        size.width * 0.4033303,
        size.height * 0.9585658,
        size.width * 0.4049315,
        size.height * 0.9591684);
    path_0.cubicTo(
        size.width * 0.4065326,
        size.height * 0.9597696,
        size.width * 0.4081337,
        size.height * 0.9603215,
        size.width * 0.4097787,
        size.height * 0.9609241);
    path_0.cubicTo(
        size.width * 0.4113798,
        size.height * 0.9615266,
        size.width * 0.4130247,
        size.height * 0.9620785,
        size.width * 0.4146258,
        size.height * 0.9626810);
    path_0.cubicTo(
        size.width * 0.5011629,
        size.height * 0.9960557,
        size.width * 0.5976618,
        size.height * 0.9992177,
        size.width * 0.6913135,
        size.height * 0.9648886);
    path_0.cubicTo(
        size.width * 0.9214427,
        size.height * 0.8805241,
        size.width * 1.047380,
        size.height * 0.6015316,
        size.width * 0.9726270,
        size.height * 0.3418101);
    path_0.cubicTo(
        size.width * 0.8978742,
        size.height * 0.08208975,
        size.width * 0.6506697,
        size.height * -0.06004152,
        size.width * 0.4205404,
        size.height * 0.02432380);
    path_0.cubicTo(
        size.width * 0.3268876,
        size.height * 0.05865203,
        size.width * 0.2504449,
        size.height * 0.1252509,
        size.width * 0.1978382,
        size.height * 0.2096671);
    path_0.cubicTo(
        size.width * 0.1968596,
        size.height * 0.2112228,
        size.width * 0.1957921,
        size.height * 0.2127278,
        size.width * 0.1948584,
        size.height * 0.2142835);
    path_0.cubicTo(
        size.width * 0.1938798,
        size.height * 0.2158392,
        size.width * 0.1928124,
        size.height * 0.2173456,
        size.width * 0.1918348,
        size.height * 0.2189013);
    path_0.cubicTo(
        size.width * 0.1908562,
        size.height * 0.2204570,
        size.width * 0.1897888,
        size.height * 0.2219620,
        size.width * 0.1888551,
        size.height * 0.2235177);
    path_0.cubicTo(
        size.width * 0.1878764,
        size.height * 0.2250747,
        size.width * 0.1868090,
        size.height * 0.2265797,
        size.width * 0.1858753,
        size.height * 0.2281354);
    path_0.cubicTo(
        size.width * 0.1848978,
        size.height * 0.2296911,
        size.width * 0.1838303,
        size.height * 0.2311975,
        size.width * 0.1828966,
        size.height * 0.2327532);
    path_0.cubicTo(
        size.width * 0.1819180,
        size.height * 0.2343089,
        size.width * 0.1808506,
        size.height * 0.2358139,
        size.width * 0.1799169,
        size.height * 0.2373696);
    path_0.cubicTo(
        size.width * 0.1789382,
        size.height * 0.2389253,
        size.width * 0.1778708,
        size.height * 0.2404316,
        size.width * 0.1768933,
        size.height * 0.2419873);
    path_0.cubicTo(
        size.width * 0.1759146,
        size.height * 0.2435430,
        size.width * 0.1748472,
        size.height * 0.2450494,
        size.width * 0.1739135,
        size.height * 0.2466051);
    path_0.cubicTo(
        size.width * 0.1729348,
        size.height * 0.2481608,
        size.width * 0.1718674,
        size.height * 0.2496658,
        size.width * 0.1709337,
        size.height * 0.2512215);
    path_0.cubicTo(
        size.width * 0.1699562,
        size.height * 0.2527772,
        size.width * 0.1688888,
        size.height * 0.2542835,
        size.width * 0.1679551,
        size.height * 0.2558392);
    path_0.cubicTo(
        size.width * 0.1669764,
        size.height * 0.2573949,
        size.width * 0.1659090,
        size.height * 0.2589000,
        size.width * 0.1649753,
        size.height * 0.2604557);
    path_0.cubicTo(
        size.width * 0.1639966,
        size.height * 0.2620127,
        size.width * 0.1629292,
        size.height * 0.2635177,
        size.width * 0.1619955,
        size.height * 0.2650734);
    path_0.cubicTo(
        size.width * 0.1610169,
        size.height * 0.2666291,
        size.width * 0.1599506,
        size.height * 0.2681354,
        size.width * 0.1590157,
        size.height * 0.2696911);
    path_0.cubicTo(
        size.width * 0.1580382,
        size.height * 0.2712468,
        size.width * 0.1569708,
        size.height * 0.2727519,
        size.width * 0.1560371,
        size.height * 0.2743076);
    path_0.cubicTo(
        size.width * 0.1550584,
        size.height * 0.2758633,
        size.width * 0.1539910,
        size.height * 0.2773696,
        size.width * 0.1530573,
        size.height * 0.2789253);
    path_0.cubicTo(
        size.width * 0.1520787,
        size.height * 0.2804810,
        size.width * 0.1510112,
        size.height * 0.2819873,
        size.width * 0.1500775,
        size.height * 0.2835430);
    path_0.cubicTo(
        size.width * 0.1491000,
        size.height * 0.2850987,
        size.width * 0.1480326,
        size.height * 0.2866038,
        size.width * 0.1470989,
        size.height * 0.2881595);
    path_0.cubicTo(
        size.width * 0.1461202,
        size.height * 0.2897152,
        size.width * 0.1450528,
        size.height * 0.2912215,
        size.width * 0.1440742,
        size.height * 0.2927772);
    path_0.cubicTo(
        size.width * 0.1430966,
        size.height * 0.2943329,
        size.width * 0.1420730,
        size.height * 0.2958392,
        size.width * 0.1410955,
        size.height * 0.2973949);
    path_0.cubicTo(
        size.width * 0.1401169,
        size.height * 0.2989506,
        size.width * 0.1390494,
        size.height * 0.3004557,
        size.width * 0.1380708,
        size.height * 0.3020114);
    path_0.cubicTo(
        size.width * 0.1370933,
        size.height * 0.3035671,
        size.width * 0.1360258,
        size.height * 0.3050734,
        size.width * 0.1350921,
        size.height * 0.3066291);
    path_0.cubicTo(
        size.width * 0.1341135,
        size.height * 0.3081848,
        size.width * 0.1330461,
        size.height * 0.3096899,
        size.width * 0.1321124,
        size.height * 0.3112468);
    path_0.cubicTo(
        size.width * 0.1311337,
        size.height * 0.3128025,
        size.width * 0.1300663,
        size.height * 0.3143076,
        size.width * 0.1291326,
        size.height * 0.3158633);
    path_0.cubicTo(
        size.width * 0.1281539,
        size.height * 0.3174190,
        size.width * 0.1270876,
        size.height * 0.3189253,
        size.width * 0.1261539,
        size.height * 0.3204810);
    path_0.cubicTo(
        size.width * 0.1251753,
        size.height * 0.3220367,
        size.width * 0.1241079,
        size.height * 0.3235418,
        size.width * 0.1231742,
        size.height * 0.3250975);
    path_0.cubicTo(
        size.width * 0.1221955,
        size.height * 0.3266532,
        size.width * 0.1211281,
        size.height * 0.3281595,
        size.width * 0.1201944,
        size.height * 0.3297152);
    path_0.cubicTo(
        size.width * 0.1192157,
        size.height * 0.3312709,
        size.width * 0.1181494,
        size.height * 0.3327759,
        size.width * 0.1172146,
        size.height * 0.3343329);
    path_0.cubicTo(
        size.width * 0.1162371,
        size.height * 0.3358886,
        size.width * 0.1151697,
        size.height * 0.3373937,
        size.width * 0.1142360,
        size.height * 0.3389494);
    path_0.cubicTo(
        size.width * 0.1132573,
        size.height * 0.3405051,
        size.width * 0.1121900,
        size.height * 0.3420114,
        size.width * 0.1112562,
        size.height * 0.3435671);
    path_0.cubicTo(
        size.width * 0.1102779,
        size.height * 0.3451228,
        size.width * 0.1092106,
        size.height * 0.3466278,
        size.width * 0.1082322,
        size.height * 0.3481848);
    path_0.cubicTo(
        size.width * 0.1072539,
        size.height * 0.3497405,
        size.width * 0.1061866,
        size.height * 0.3512456,
        size.width * 0.1052528,
        size.height * 0.3528013);
    path_0.cubicTo(
        size.width * 0.1042745,
        size.height * 0.3543570,
        size.width * 0.1032073,
        size.height * 0.3558633,
        size.width * 0.1022734,
        size.height * 0.3574190);
    path_0.cubicTo(
        size.width * 0.1012951,
        size.height * 0.3589747,
        size.width * 0.1002278,
        size.height * 0.3604797,
        size.width * 0.09929393,
        size.height * 0.3620354);
    path_0.cubicTo(
        size.width * 0.09831562,
        size.height * 0.3635924,
        size.width * 0.09724843,
        size.height * 0.3650975,
        size.width * 0.09631449,
        size.height * 0.3666532);
    path_0.cubicTo(
        size.width * 0.09533618,
        size.height * 0.3682089,
        size.width * 0.09426888,
        size.height * 0.3697152,
        size.width * 0.09333506,
        size.height * 0.3712709);
    path_0.cubicTo(
        size.width * 0.09235674,
        size.height * 0.3728266,
        size.width * 0.09128933,
        size.height * 0.3743316,
        size.width * 0.09035551,
        size.height * 0.3758873);
    path_0.cubicTo(
        size.width * 0.08937719,
        size.height * 0.3774430,
        size.width * 0.08831000,
        size.height * 0.3789494,
        size.width * 0.08737618,
        size.height * 0.3805051);
    path_0.cubicTo(
        size.width * 0.08639787,
        size.height * 0.3820608,
        size.width * 0.08533045,
        size.height * 0.3835671,
        size.width * 0.08439663,
        size.height * 0.3851228);
    path_0.cubicTo(
        size.width * 0.08341831,
        size.height * 0.3866785,
        size.width * 0.08235112,
        size.height * 0.3881835,
        size.width * 0.08137281,
        size.height * 0.3897392);
    path_0.cubicTo(
        size.width * 0.08039449,
        size.height * 0.3912949,
        size.width * 0.07932730,
        size.height * 0.3928013,
        size.width * 0.07839337,
        size.height * 0.3943570);
    path_0.cubicTo(
        size.width * 0.07741506,
        size.height * 0.3959127,
        size.width * 0.07634775,
        size.height * 0.3974177,
        size.width * 0.07541393,
        size.height * 0.3989734);
    path_0.cubicTo(
        size.width * 0.07443562,
        size.height * 0.4005304,
        size.width * 0.07336820,
        size.height * 0.4020354,
        size.width * 0.07243438,
        size.height * 0.4035911);
    path_0.cubicTo(
        size.width * 0.07145607,
        size.height * 0.4051468,
        size.width * 0.07038888,
        size.height * 0.4066532,
        size.width * 0.06945506,
        size.height * 0.4082089);
    path_0.cubicTo(
        size.width * 0.06847674,
        size.height * 0.4097646,
        size.width * 0.06740933,
        size.height * 0.4112696,
        size.width * 0.06647551,
        size.height * 0.4128253);
    path_0.cubicTo(
        size.width * 0.06549719,
        size.height * 0.4143810,
        size.width * 0.06443000,
        size.height * 0.4158873,
        size.width * 0.06345169,
        size.height * 0.4174430);
    path_0.cubicTo(
        size.width * 0.06247326,
        size.height * 0.4189987,
        size.width * 0.06140596,
        size.height * 0.4205051,
        size.width * 0.06047213,
        size.height * 0.4220608);
    path_0.cubicTo(
        size.width * 0.05949382,
        size.height * 0.4236165,
        size.width * 0.05842663,
        size.height * 0.4251215,
        size.width * 0.05749281,
        size.height * 0.4266772);
    path_0.cubicTo(
        size.width * 0.05651438,
        size.height * 0.4282329,
        size.width * 0.05544708,
        size.height * 0.4297392,
        size.width * 0.05451326,
        size.height * 0.4312949);
    path_0.cubicTo(
        size.width * 0.05353494,
        size.height * 0.4328506,
        size.width * 0.05246775,
        size.height * 0.4343570,
        size.width * 0.05153393,
        size.height * 0.4359127);
    path_0.cubicTo(
        size.width * 0.05055551,
        size.height * 0.4374684,
        size.width * 0.04948820,
        size.height * 0.4389734,
        size.width * 0.04855438,
        size.height * 0.4405291);
    path_0.cubicTo(
        size.width * 0.002662034,
        size.height * 0.5111937,
        size.width * -0.01352483,
        size.height * 0.6048937,
        size.width * 0.01226742,
        size.height * 0.6945785);
    path_0.cubicTo(
        size.width * 0.03810404,
        size.height * 0.7842646,
        size.width * 0.1000054,
        size.height * 0.8493076,
        size.width * 0.1739135,
        size.height * 0.8760076);
    path_0.cubicTo(
        size.width * 0.1755146,
        size.height * 0.8766089,
        size.width * 0.1771157,
        size.height * 0.8771608,
        size.width * 0.1787607,
        size.height * 0.8777633);
    path_0.lineTo(size.width * 0.1779157, size.height * 0.8766089);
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
