//screens/summary_screen
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/category_provider.dart';
import 'package:fl_chart/fl_chart.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);

    int totalGuests = 0;
    int totalExpense = 0;
    int totalMen = 0;
    int totalWomen = 0;
    int totalChildren = 0;

    for (var category in categoryProvider.categories) {
      totalGuests += category.totalGuests;
      totalExpense += category.totalExpense;
      for (var guest in category.guests) {
        totalMen += guest.men;
        totalWomen += guest.women;
        totalChildren += guest.children;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Overall Summary'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 6,
              shadowColor: Colors.deepPurple.shade100,
              color: Colors.deepPurple.shade50,
              child: ListTile(
                title: const Text('Total Guests & Expense',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                subtitle: Text(
                  'Guests: $totalGuests  |  Total Cost: $totalExpense',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Guest Distribution',
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 6,
                shadowColor: Colors.deepPurple.shade100,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: PieChart(
                    PieChartData(
                      sections: [
                        PieChartSectionData(
                          color: Colors.blue,
                          value: totalMen.toDouble(),
                          title: 'Men ($totalMen)',
                          titleStyle: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        PieChartSectionData(
                          color: Colors.pink,
                          value: totalWomen.toDouble(),
                          title: 'Women ($totalWomen)',
                          titleStyle: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        PieChartSectionData(
                          color: Colors.green,
                          value: totalChildren.toDouble(),
                          title: 'Children ($totalChildren)',
                          titleStyle: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                      ],
                      sectionsSpace: 4,
                      centerSpaceRadius: 50,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
