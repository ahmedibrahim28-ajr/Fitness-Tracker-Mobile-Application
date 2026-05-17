import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';


class SimpleGraph extends StatelessWidget {
  const SimpleGraph({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: SizedBox(
        width: double.infinity,
        child: Graph(),
      ),
    );
  }
}

class Graph extends StatelessWidget {
  const Graph({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final data = List.generate(
        7, (i) => GraphPoint(day: i.toDouble(), value: Random().nextInt(100).toDouble()));
    final spots = data.map((e) => FlSpot(e.day, e.value)).toList();
    final maxY = data.map((e) => e.value).reduce(max) + 10;
    return LineChart(
        LineChartData(
          minX: 0,
          maxX: 6,
          minY: 0,
          maxY: maxY,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: false,
              belowBarData: BarAreaData(
                show: true,
                color: Colors.blue[300]
              )
            )
          ],
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
        )
    );
  }
}

class GraphPoint {
  final double day;
  final double value;

  const GraphPoint({required this.day, required this.value});
}
