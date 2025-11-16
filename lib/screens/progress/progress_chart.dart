import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ProgressChart extends StatelessWidget {
  final List<Map<String, dynamic>> moodData; // [{ "day": "Mon", "value": 4 }]
  final List<Map<String, dynamic>> sleepData; // [{ "day": "Mon", "hrs": 7.5 }]
  final List<Map<String, dynamic>> screenData; // [{ "day": "Mon", "hrs": 3 }]

  const ProgressChart({
    Key? key,
    required this.moodData,
    required this.sleepData,
    required this.screenData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Wellness Progress"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("📈 Mood Trend (1–5 Scale)"),
            SizedBox(height: 220, child: _buildMoodLineChart()),
            SizedBox(height: 25),
            _sectionTitle("💤 Sleep Hours (Past Days)"),
            SizedBox(height: 220, child: _buildSleepChart()),
            SizedBox(height: 25),
            _sectionTitle("📱 Screen Time (Hours / Day)"),
            SizedBox(height: 220, child: _buildScreenChart()),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(text,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700));
  }

  /// 1️⃣ Mood Line Chart
  Widget _buildMoodLineChart() {
    return LineChart(
      LineChartData(
        backgroundColor: Colors.white,
        lineBarsData: [
          LineChartBarData(
            spots: moodData
                .asMap()
                .entries
                .map((e) =>
                    FlSpot(e.key.toDouble(), e.value["value"].toDouble()))
                .toList(),
            isCurved: true,
            barWidth: 3,
            belowBarData:
                BarAreaData(show: true, color: Colors.blue.withOpacity(0.3)),
            dotData: FlDotData(show: true),
            color: Colors.blue,
          )
        ],
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(sideTitles: _dayLabels(moodData)),
          leftTitles: AxisTitles(
            sideTitles:
                SideTitles(showTitles: true, interval: 1, reservedSize: 30),
          ),
        ),
        minY: 0,
        maxY: 5,
      ),
    );
  }

  /// 2️⃣ Sleep Hours Bar Chart
  Widget _buildSleepChart() {
    return BarChart(
      BarChartData(
        backgroundColor: Colors.white,
        barGroups: sleepData
            .asMap()
            .entries
            .map((e) => BarChartGroupData(
                  x: e.key,
                  barRods: [
                    BarChartRodData(
                      toY: e.value["hrs"].toDouble(),
                      width: 14,
                      color: Colors.deepPurple,
                    ),
                  ],
                ))
            .toList(),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(sideTitles: _dayLabels(sleepData)),
        ),
        maxY: 12,
        minY: 0,
      ),
    );
  }

  /// 3️⃣ Screen Time Chart
  Widget _buildScreenChart() {
    return BarChart(
      BarChartData(
        backgroundColor: Colors.white,
        barGroups: screenData
            .asMap()
            .entries
            .map((e) => BarChartGroupData(
                  x: e.key,
                  barRods: [
                    BarChartRodData(
                      toY: e.value["hrs"].toDouble(),
                      width: 14,
                      color: Colors.orange,
                    ),
                  ],
                ))
            .toList(),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(sideTitles: _dayLabels(screenData)),
        ),
        maxY: 12,
        minY: 0,
      ),
    );
  }

  /// Helper: Day Labels
  SideTitles _dayLabels(List data) {
    return SideTitles(
      showTitles: true,
      getTitlesWidget: (value, meta) {
        if (value.toInt() >= data.length) return Text("");
        return Text(data[value.toInt()]["day"], style: TextStyle(fontSize: 12));
      },
    );
  }
}
