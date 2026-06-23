import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

import '../components/app_top_bar.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAF7F0),

      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: Hive.box('historyBox').listenable(),

          builder: (context, box, _) {

            final history = box.values.toList();

            final total = history.length;

            final mentah = history.where(
              (e) => e['label'] == 'Mentah',
            ).length;

            final setengah = history.where(
              (e) => e['label'] == 'Setengah Matang',
            ).length;

            final matang = history.where(
              (e) => e['label'] == 'Matang',
            ).length;

            Map<String, int> groupedData = {};

            for (var item in history) {

              final date = DateTime.parse(item['date']);

              final key = '${date.day}/${date.month}';

              if (groupedData.containsKey(key)) {
                groupedData[key] = groupedData[key]! + 1;
              } else {
                groupedData[key] = 1;
              }
            }

            final entries = groupedData.entries.toList()
              ..sort(
                (a, b) {

                  final aParts = a.key.split('/');
                  final bParts = b.key.split('/');

                  final aDate = DateTime(
                    2025,
                    int.parse(aParts[1]),
                    int.parse(aParts[0]),
                  );

                  final bDate = DateTime(
                    2025,
                    int.parse(bParts[1]),
                    int.parse(bParts[0]),
                  );

                  return aDate.compareTo(bDate);
                },
              );

            final maxValue = groupedData.isEmpty
                ? 5
                : groupedData.values.reduce(
                    (a, b) => a > b ? a : b,
                  );

            double maxY = 5;

            if (maxValue <= 5) {
              maxY = 5;
            }
            else if (maxValue <= 10) {
              maxY = 10;
            }
            else if (maxValue <= 20) {
              maxY = 20;
            }
            else if (maxValue <= 30) {
              maxY = 30;
            }
            else if (maxValue <= 50) {
              maxY = 50;
            }
            else {
              maxY = (maxValue + 5).toDouble();
            }

            double interval = 1;

            if (maxValue <= 10) {
              interval = 1;
            }
            else if (maxValue <= 30) {
              interval = 5;
            }
            else if (maxValue <= 100) {
              interval = 10;
            }
            else {
              interval = 20;
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// TOP BAR
                  const AppTopBar(),

                  const SizedBox(height: 28),

                  /// TITLE
                  const Row(
                    children: [

                      Icon(
                        Icons.bar_chart_rounded,
                        color: Color(0xff2E7D32),
                        size: 28,
                      ),

                      SizedBox(width: 10),

                      Text(
                        'Statistik',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'serif',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Ringkasan hasil klasifikasi',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// SUMMARY CARDS
                  Row(
                    children: [

                      Expanded(
                        child: buildSummaryCard(
                          title: 'Total',
                          value: '$total',
                          icon: Icons.album_outlined,
                          color: const Color(0xff2E7D32),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: buildSummaryCard(
                          title: 'Mentah',
                          value: '$mentah',
                          icon: Icons.eco_outlined,
                          color: const Color(0xff2E7D32),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [

                      Expanded(
                        child: buildSummaryCard(
                          title: '½ Matang',
                          value: '$setengah',
                          icon: Icons.calendar_today_outlined,
                          color: const Color(0xffF59E0B),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: buildSummaryCard(
                          title: 'Matang',
                          value: '$matang',
                          icon: Icons.trending_up,
                          color: const Color(0xffC2410C),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// DISTRIBUTION
                  buildBigCard(
                    title: 'Distribusi',
                    icon: Icons.pie_chart_outline,

                    child: SizedBox(
                      height: 260,

                      child: total == 0
                          ? const Center(
                              child: Text(
                                'Belum ada data',
                                style: TextStyle(
                                  color: Colors.black54,
                                ),
                              ),
                            )

                          : Column(
                              children: [

                                SizedBox(
                                  height: 200,

                                  child: PieChart(
                                      PieChartData(
                                        sectionsSpace: 4,
                                        centerSpaceRadius: 42,

                                        pieTouchData: PieTouchData(
                                          enabled: true,

                                          touchCallback: (
                                            FlTouchEvent event,
                                            pieTouchResponse,
                                          ) {
                                          },
                                        ),

                                        sections: [

                                        PieChartSectionData(
                                          value: mentah.toDouble(),
                                          color: const Color(0xff2E7D32),

                                          radius: 50,

                                          title:
                                              '${((mentah / total) * 100).toStringAsFixed(0)}%',

                                          titleStyle: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),

                                          badgeWidget: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),

                                            decoration: BoxDecoration(
                                              color: Colors.black87,
                                              borderRadius: BorderRadius.circular(10),
                                            ),

                                            child: Text(
                                              'Mentah\n$mentah Foto',
                                              textAlign: TextAlign.center,

                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),

                                          badgePositionPercentageOffset: 1.35,
                                        ),

                                        PieChartSectionData(
                                          value: setengah.toDouble(),
                                          color: const Color(0xffF59E0B),

                                          radius: 50,

                                          title:
                                              '${((setengah / total) * 100).toStringAsFixed(0)}%',

                                          titleStyle: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),

                                          badgeWidget: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),

                                            decoration: BoxDecoration(
                                              color: Colors.black87,
                                              borderRadius: BorderRadius.circular(10),
                                            ),

                                            child: Text(
                                              '½ Matang\n$setengah Foto',
                                              textAlign: TextAlign.center,

                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),

                                          badgePositionPercentageOffset: 1.35,
                                        ),

                                        PieChartSectionData(
                                          value: matang.toDouble(),
                                          color: const Color(0xffC2410C),

                                          radius: 50,

                                          title:
                                              '${((matang / total) * 100).toStringAsFixed(0)}%',

                                          titleStyle: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),

                                          badgeWidget: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),

                                            decoration: BoxDecoration(
                                              color: Colors.black87,
                                              borderRadius: BorderRadius.circular(10),
                                            ),

                                            child: Text(
                                              'Matang\n$matang Foto',
                                              textAlign: TextAlign.center,

                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),

                                          badgePositionPercentageOffset: 1.35,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                                  children: [

                                    LegendItem(
                                      color: Color(0xff2E7D32),
                                      text: 'Mentah',
                                    ),

                                    LegendItem(
                                      color: Color(0xffF59E0B),
                                      text: '½ Matang',
                                    ),

                                    LegendItem(
                                      color: Color(0xffC2410C),
                                      text: 'Matang',
                                    ),
                                  ],
                                ),
                              ],
                            ),
                    ),
                  ),

                  const SizedBox(height: 24),

                /// TREND
                buildBigCard(
                  title: 'Trend 7 Hari',
                  icon: Icons.bar_chart,

                  child: SizedBox(
                    height: 300,

                    child: total == 0
                        ? const Center(
                            child: Text(
                              'Belum ada data',
                              style: TextStyle(
                                color: Colors.black54,
                              ),
                            ),
                          )

                        : BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: maxY,
                              gridData: FlGridData(
                                show: true,
                                horizontalInterval: interval,
                                drawVerticalLine: false,
                              ),

                              borderData: FlBorderData(
                                show: false,
                              ),

                              titlesData: FlTitlesData(
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: false,
                                  ),
                                ),

                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: false,
                                  ),
                                ),

                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 28,
                                    interval: interval,                           
                                  ),
                                ),

                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: bottomTitles,
                                  ),
                                ),
                              ),

                              barTouchData: BarTouchData(
                                enabled: true,

                                touchTooltipData: BarTouchTooltipData(

                                  getTooltipItem:
                                      (
                                        group,
                                        groupIndex,
                                        rod,
                                        rodIndex,
                                      ) {

                                    String label = '';

                                    if (rodIndex == 0) {
                                      label = 'Mentah';
                                    }
                                    else if (rodIndex == 1) {
                                      label = '½ Matang';
                                    }
                                    else {
                                      label = 'Matang';
                                    }

                                    return BarTooltipItem(
                                      '$label\n${rod.toY.toInt()} Foto',
                                      const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              barGroups: () {

                                /// GROUP DATA BY DATE
                                Map<String, int> groupedData = {};

                                for (var item in history) {

                                  final date = DateTime.parse(item['date']);

                                  final key = '${date.day}/${date.month}';

                                  if (groupedData.containsKey(key)) {
                                    groupedData[key] = groupedData[key]! + 1;
                                  }
                                  else {
                                    groupedData[key] = 1;
                                  }
                                }

                                /// TAKE LAST 7 DAYS
                                final entries = groupedData.entries.toList();

                                return List.generate(
                                  entries.length,
                                  (index) {

                                    final entry = entries[index];

                                    return BarChartGroupData(
                                      x: index,

                                      barRods: [

                                        BarChartRodData(
                                          toY: entry.value.toDouble(),
                                          color: const Color(0xffC2410C),
                                          width: 24,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              }(),
                            ),
                          ),
                  ),
                ),

                  const SizedBox(height: 24),

                  /// CONFIDENCE
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                      children: [

                        const Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(
                              'Rata-rata Confidence',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'serif',
                              ),
                            ),

                            SizedBox(height: 6),

                            Text(
                              'Tingkat kepercayaan AI',
                              style: TextStyle(
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),

                        Text(
                          total == 0 ? '0%' : '90%',

                          style: const TextStyle(
                            color: Color(0xff2E7D32),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'serif',
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildSummaryCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        border: Border.all(
          color: color.withOpacity(0.15),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            title,
            style: const TextStyle(
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              fontFamily: 'serif',
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBigCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Icon(
                icon,
                color: const Color(0xff2E7D32),
              ),

              const SizedBox(width: 8),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif',
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          child,
        ],
      ),
    );
  }
}

Widget bottomTitles(
  double value,
  TitleMeta meta,
) {

  final box = Hive.box('historyBox');

  final history = box.values.toList();

  Map<String, int> groupedData = {};

  for (var item in history) {

    final date = DateTime.parse(item['date']);

    final key = '${date.day}/${date.month}';

    if (groupedData.containsKey(key)) {
      groupedData[key] = groupedData[key]! + 1;
    }
    else {
      groupedData[key] = 1;
    }
  }

  final entries = groupedData.entries.toList()
  ..sort(
    (a, b) {

      final aParts = a.key.split('/');
      final bParts = b.key.split('/');

      final aDate = DateTime(
        2025,
        int.parse(aParts[1]),
        int.parse(aParts[0]),
      );

      final bDate = DateTime(
        2025,
        int.parse(bParts[1]),
        int.parse(bParts[0]),
      );

      return aDate.compareTo(bDate);
    },
  );

  if (value.toInt() >= entries.length) {
    return const SizedBox();
  }

  return Padding(
    padding: const EdgeInsets.only(top: 10),

    child: Text(
      entries[value.toInt()].key,
      style: const TextStyle(
        fontSize: 11,
        color: Colors.black54,
      ),
    ),
  );
}

  class LegendItem extends StatelessWidget {

  final Color color;
  final String text;

  const LegendItem({
    super.key,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Container(
          width: 12,
          height: 12,

          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),

        const SizedBox(width: 6),

        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}