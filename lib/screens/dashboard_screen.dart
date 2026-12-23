import 'package:flutter/material.dart';
import 'package:flutter_app_day1/models/product.dart';
import 'package:flutter_app_day1/screens/product_detail_screen.dart';

import '../widgets/metric_card.dart';
import '../widgets/metric_grid.dart';
import '../widgets/section_card.dart';
import '../widgets/status_label.dart';

class DashboardScreen extends StatelessWidget {
  final demoProduct = Product(
    name: "Laptop",
    currentStock: 20,
    minimumStock: 10,
  );
  DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: demoProduct,),
                  ),
                );
              },
              child: Text("Open Demo Product"),
            ),
            Text(
              'Field Service Summary',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text('Day 2 responsive dashboard'),
            const SizedBox(height: 24),
            const MetricGrid(
              children: [
                MetricCard(
                  label: 'Open Requests',
                  value: '12',
                  icon: Icons.inbox,
                  color: Colors.blue,
                ),
                MetricCard(
                  label: 'In Progress',
                  value: '7',
                  icon: Icons.timelapse,
                  color: Colors.orange,
                ),
                MetricCard(
                  label: 'Completed',
                  value: '34',
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
                MetricCard(
                  label: 'Urgent',
                  value: '3',
                  icon: Icons.warning,
                  color: Colors.red,
                ),
              ],
            ),
            const SizedBox(height: 24),
            const SectionCard(
              title: 'Today',
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.build_circle),
                    title: Text('Inspection Area A'),
                    subtitle: Text('09.00 - 10.30'),
                  ),
                  Divider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.assignment),
                    title: Text('Review work request'),
                    subtitle: Text('11.00 - 12.00'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const SectionCard(
              title: 'Recent Activity',
              child: Column(
                children: [
                  _ActivityRow(
                    title: 'Panel check completed',
                    status: 'DONE',
                    color: Colors.green,
                  ),
                  SizedBox(height: 12),
                  _ActivityRow(
                    title: 'Cable replacement in Area B',
                    status: 'URGENT',
                    color: Colors.red,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final String title;
  final String status;
  final Color color;

  const _ActivityRow({
    required this.title,
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title)),
        const SizedBox(width: 12),
        StatusLabel(text: status, color: color),
      ],
    );
  }
}
