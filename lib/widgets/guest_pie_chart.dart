//widgets/guest_pie_chart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class GuestPieChart extends StatelessWidget {
  final int men;
  final int women;
  final int children;

  const GuestPieChart({
    super.key,
    required this.men,
    required this.women,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final total = men + women + children;
    if (total == 0) {
      return const Center(child: Text('No guests to display.'));
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      shadowColor: Colors.deepPurple.withOpacity(0.3),
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: PieChart(
          PieChartData(
            sections: [
              PieChartSectionData(
                color: Colors.blue.shade400,
                value: men.toDouble(),
                title: 'Men ($men)',
                radius: 60,
                titleStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey),
              ),
              PieChartSectionData(
                color: Colors.pink.shade400,
                value: women.toDouble(),
                title: 'Women ($women)',
                radius: 60,
                titleStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey),
              ),
              PieChartSectionData(
                color: Colors.green.shade400,
                value: children.toDouble(),
                title: 'Children ($children)',
                radius: 60,
                titleStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey),
              ),
            ],
            centerSpaceRadius: 100,
            sectionsSpace: 10,
          ),
        ),
      ),
    );
  }
}
