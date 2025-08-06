import 'package:flutter/material.dart';
import 'dart:math' as math;

class FinancialDashboard extends StatefulWidget {
  const FinancialDashboard({super.key});

  @override
  _FinancialDashboardState createState() => _FinancialDashboardState();
}

class _FinancialDashboardState extends State<FinancialDashboard>
    with TickerProviderStateMixin {
  String selectedPeriod = 'Week';
  int selectedTimeIndex = 4;
  late AnimationController _chartAnimationController;
  late AnimationController _pieAnimationController;
  late Animation<double> _chartAnimation;
  late Animation<double> _pieAnimation;

  final Map<String, Map<String, dynamic>> periodData = {
    'Week': {
      'labels': ['21\nSun', '22\nMon', '23\nTue', '24\nWed', '25\nThu', '26\nFri', '27\nSat'],
      'chartData': [0.3, 0.5, -0.2, 0.8, -0.4, 0.6, -0.3, 0.9, -0.1, 0.4,
                   -0.6, 0.7, -0.2, 0.5, 0.8, -0.3, 0.2, -0.7, 0.6, -0.1,
                   0.4, -0.5, 0.9, -0.2, 0.3, 0.7, -0.4, 0.1, -0.8, 0.5,
                   -0.3, 0.6, 0.2, -0.4, 0.8, -0.1, 0.5, -0.6, 0.3, 0.7,
                   -0.2, 0.4, -0.5, 0.9, -0.3, 0.1, 0.6, -0.4, 0.8, -0.2]
    },
    'Month': {
      'labels': ['03\nMar', '04\nApr', '05\nMay', '06\nJun', '07\nJul', '08\nAug', '09\nSep'],
      'chartData': [0.4, -0.3, 0.7, -0.5, 0.2, 0.8, -0.1, 0.6, -0.4, 0.3,
                   0.9, -0.2, 0.5, -0.6, 0.1, 0.7, -0.3, 0.4, 0.8, -0.5,
                   0.2, -0.7, 0.6, -0.1, 0.9, -0.4, 0.3, 0.5, -0.2, 0.8,
                   -0.6, 0.4, 0.1, -0.3, 0.7, -0.5, 0.2, 0.9, -0.1, 0.6,
                   -0.4, 0.8, -0.2, 0.5, 0.3, -0.7, 0.4, -0.1, 0.6, 0.9]
    },
    'Year': {
      'labels': ['2019', '2020', '2021', '2022', '2023', '2024', '2025'],
      'chartData': [0.5, -0.4, 0.8, -0.2, 0.6, 0.3, -0.7, 0.9, -0.1, 0.4,
                   -0.5, 0.7, -0.3, 0.2, 0.8, -0.4, 0.6, -0.2, 0.5, 0.9,
                   -0.3, 0.1, -0.6, 0.7, -0.4, 0.8, 0.2, -0.5, 0.3, 0.6,
                   -0.1, 0.9, -0.7, 0.4, 0.5, -0.2, 0.8, -0.3, 0.1, 0.7,
                   -0.4, 0.6, -0.5, 0.2, 0.9, -0.1, 0.3, 0.8, -0.6, 0.4]
    }
  };

  final List<Map<String, dynamic>> expenseCategories = [
    {'name': 'Home', 'percentage': 15, 'amount': 450, 'color': Color(0xFF4ade80)},
    {'name': 'Family', 'percentage': 25, 'amount': 750, 'color': Color(0xFF22c55e)},
    {'name': 'Food', 'percentage': 25, 'amount': 750, 'color': Color(0xFF16a34a)},
    {'name': 'Other', 'percentage': 35, 'amount': 1050, 'color': Color(0xFF15803d)},
  ];

  @override
  void initState() {
    super.initState();
    _chartAnimationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    _pieAnimationController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    _chartAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _chartAnimationController, curve: Curves.easeInOut)
    );
    _pieAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _pieAnimationController, curve: Curves.easeInOut)
    );

    _chartAnimationController.forward();
    _pieAnimationController.forward();
  }

  @override
  void dispose() {
    _chartAnimationController.dispose();
    _pieAnimationController.dispose();
    super.dispose();
  }

  void changePeriod(String period) {
    setState(() {
      selectedPeriod = period;
      selectedTimeIndex = periodData[period]!['labels'].length ~/ 2;
    });
    _chartAnimationController.reset();
    _chartAnimationController.forward();
  }

  void navigateTime(int direction) {
    final labels = periodData[selectedPeriod]!['labels'] as List<String>;
    setState(() {
      if (direction == -1 && selectedTimeIndex > 0) {
        selectedTimeIndex--;
      } else if (direction == 1 && selectedTimeIndex < labels.length - 1) {
        selectedTimeIndex++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentData = periodData[selectedPeriod]!;
    final labels = currentData['labels'] as List<String>;
    final chartData = currentData['chartData'] as List<double>;

    return Container(
      width: 350,
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF166534), Color(0xFF14532d)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Stats
          Row(
            children: [
              Expanded(child: _buildStatCard('Expenses:', '3000', 'AED')),
              Expanded(child: _buildStatCard('Income:', '7000', 'AED')),
              Expanded(child: _buildStatCard('Balance:', '4000', 'AED')),
            ],
          ),
          SizedBox(height: 24),

          // Period Selector
          Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: ['Week', 'Month', 'Year'].map((period) {
                return Expanded(
                  child: GestureDetector(
                    onTap: () => changePeriod(period),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      padding: EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: selectedPeriod == period
                            ? Colors.white
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        period,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selectedPeriod == period
                              ? Color(0xFF166534)
                              : Colors.white70,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 24),

          // Chart
          AnimatedBuilder(
            animation: _chartAnimation,
            builder: (context, child) {
              return Container(
                height: 120,
                child: CustomPaint(
                  painter: WaveChartPainter(
                    data: chartData,
                    animation: _chartAnimation.value,
                  ),
                  size: Size.infinite,
                ),
              );
            },
          ),
          SizedBox(height: 16),

          // Time Navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: selectedTimeIndex > 0 ? () => navigateTime(-1) : null,
                icon: Icon(
                  Icons.chevron_left,
                  color: selectedTimeIndex > 0 ? Colors.white70 : Colors.white30,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: labels.asMap().entries.map((entry) {
                      int index = entry.key;
                      String label = entry.value;
                      bool isSelected = index == selectedTimeIndex;

                      return GestureDetector(
                        onTap: () => setState(() => selectedTimeIndex = index),
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            children: [
                              if (isSelected)
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF22c55e),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      label.split('\n')[0],
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                )
                              else
                                SizedBox(
                                  width: 32,
                                  height: 32,
                                  child: Center(
                                    child: Text(
                                      label.split('\n')[0],
                                      style: TextStyle(
                                        color: Colors.white60,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              SizedBox(height: 4),
                              Text(
                                label.contains('\n') ? label.split('\n')[1] : '',
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              IconButton(
                onPressed: selectedTimeIndex < labels.length - 1 ? () => navigateTime(1) : null,
                icon: Icon(
                  Icons.chevron_right,
                  color: selectedTimeIndex < labels.length - 1 ? Colors.white70 : Colors.white30,
                ),
              ),
            ],
          ),
          SizedBox(height: 24),

          // Expenses Details
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Expenses details:',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'All transaction',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),

          // Pie Chart and Categories
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pie Chart
              AnimatedBuilder(
                animation: _pieAnimation,
                builder: (context, child) {
                  return Container(
                    width: 80,
                    height: 80,
                    child: CustomPaint(
                      painter: PieChartPainter(
                        categories: expenseCategories,
                        animation: _pieAnimation.value,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(width: 24),

              // Categories List
              Expanded(
                child: Column(
                  children: expenseCategories.map((category) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: category['color'],
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 12),
                          Text(
                            category['name'],
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            '${category['percentage']}%',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 14,
                            ),
                          ),
                          Spacer(),
                          Text(
                            '${category['amount']} AED',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, String currency) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 4),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: TextStyle(
                  color: Color(0xFF4ade80),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: ' $currency',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class WaveChartPainter extends CustomPainter {
  final List<double> data;
  final double animation;

  WaveChartPainter({required this.data, required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final double barWidth = size.width / data.length;
    final double centerY = size.height / 2;
    final double maxHeight = size.height * 0.4;

    for (int i = 0; i < data.length; i++) {
      final double animatedIndex = animation * data.length;
      if (i > animatedIndex) continue;

      final double x = i * barWidth + barWidth / 2;
      final double barHeight = data[i] * maxHeight * animation;

      // Determine color based on positive/negative value
      paint.color = data[i] >= 0
          ? Color(0xFF22c55e).withOpacity(0.8)
          : Color(0xFF22c55e).withOpacity(0.4);

      // Draw bar from center
      if (data[i] >= 0) {
        // Positive bar (upward)
        canvas.drawLine(
          Offset(x, centerY),
          Offset(x, centerY - barHeight.abs()),
          paint,
        );
      } else {
        // Negative bar (downward)
        canvas.drawLine(
          Offset(x, centerY),
          Offset(x, centerY + barHeight.abs()),
          paint,
        );
      }
    }

    // Draw center line
    final centerPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, centerY),
      Offset(size.width, centerY),
      centerPaint,
    );
  }

  @override
  bool shouldRepaint(WaveChartPainter oldDelegate) {
    return oldDelegate.animation != animation || oldDelegate.data != data;
  }
}

class PieChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> categories;
  final double animation;

  PieChartPainter({required this.categories, required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 * 0.8;

    double startAngle = -math.pi / 2;

    for (int i = 0; i < categories.length; i++) {
      final category = categories[i];
      final sweepAngle = (category['percentage'] / 100) * 2 * math.pi * animation;

      final paint = Paint()
        ..color = category['color']
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(PieChartPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}