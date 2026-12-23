import 'package:flutter/material.dart';

import '../widgets/metric_card.dart';
import '../widgets/metric_grid.dart';

 
class ResponsiveLabScreen extends StatelessWidget {
  const ResponsiveLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery untuk informasi ukuran window secara keseluruhan
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 700;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Lab')),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 64 : 16,
          vertical: 24,
        ),
        children: [
          Text(
            'Dashboard',
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text('Field service summary', style: textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text('Width: ${width.toStringAsFixed(0)}'),
          const SizedBox(height: 24),
          // konten tidak melebar berlebihan di layar lebar
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                color: Theme.of(context).colorScheme.primaryContainer,
                child: const Text('Responsive content (max 720)'),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // LayoutBuilder untuk constraint dari parent langsung
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 600) {
                return const Row(
                  children: [
                    Expanded(child: _Panel(label: 'Left')),
                    SizedBox(width: 16),
                    Expanded(child: _Panel(label: 'Right')),
                  ],
                );
              }

              return const Column(
                children: [
                  _Panel(label: 'Top'),
                  SizedBox(height: 16),
                  _Panel(label: 'Bottom'),
                ],
              );
            },
          ),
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
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  final String label;

  const _Panel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: SizedBox(
        height: 140,
        width: double.infinity,
        child: Center(child: Text(label)),
      ),
    );
  }
}
