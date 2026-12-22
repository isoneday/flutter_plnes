import 'package:flutter/material.dart';

import '../widgets/metric_card.dart';
import '../widgets/metric_grid.dart';
import '../widgets/product_summary_card.dart';
import '../widgets/section_card.dart';

// semua memakai LayoutBuilder karena yang menentukan
// layout adalah ruang dari parent, bukan ukuran window
class PairChallenge23 extends StatelessWidget {
  const PairChallenge23({super.key});

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: const Text('Pair Challenge 2.3')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: 'Pair 1: Responsive Profile Card',
            child: ResponsiveProfile(),
          ),
          gap,
          SectionCard(
            title: 'Pair 2: Responsive Metric Grid',
            child: MetricGrid(
              children: [
                MetricCard(
                  label: 'Open',
                  value: '12',
                  icon: Icons.inbox,
                  color: Colors.blue,
                ),
                MetricCard(
                  label: 'Completed',
                  value: '34',
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
              ],
            ),
          ),
          gap,
          SectionCard(
            title: 'Pair 3: Responsive Product Summary',
            child: ResponsiveProducts(),
          ),
          gap,
          SectionCard(
            title: 'Pair 4: Responsive Login Shell',
            child: ResponsiveLoginShell(),
          ),
        ],
      ),
    );
  }
}

// 500: cukup untuk avatar dan role dalam satu baris
class ResponsiveProfile extends StatelessWidget {
  const ResponsiveProfile({super.key});

  @override
  Widget build(BuildContext context) {
    const avatar = CircleAvatar(radius: 32, child: Icon(Icons.person));

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 500) {
          return const Row(
            children: [
              avatar,
              SizedBox(width: 24),
              Expanded(
                child: Text('Iswandi saputra\nMobile Application Developer'),
              ),
            ],
          );
        }

        return const Center(
          child: Column(
            children: [
              avatar,
              SizedBox(height: 12),
              Text(
                'Iswandi saputra\nMobile Application Developer',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}

// 600: setiap card masih mendapat sekitar 300 saat berdampingan
class ResponsiveProducts extends StatelessWidget {
  const ResponsiveProducts({super.key});

  @override
  Widget build(BuildContext context) {
    const first = ProductSummaryCard(
      name: 'Flour A',
      currentStock: 18,
      minimumStock: 20,
    );
    const second = ProductSummaryCard(
      name: 'Flour B',
      currentStock: 45,
      minimumStock: 20,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 600) {
          return const Row(
            children: [
              Expanded(child: first),
              SizedBox(width: 12),
              Expanded(child: second),
            ],
          );
        }

        return const Column(children: [first, second]);
      },
    );
  }
}

// 700: di atasnya, panel brand muat di samping form
class ResponsiveLoginShell extends StatelessWidget {
  const ResponsiveLoginShell({super.key});

  @override
  Widget build(BuildContext context) {
    const brand = Column(
      children: [
        Icon(Icons.flutter_dash, size: 64),
        SizedBox(height: 8),
        Text('Field Service', textAlign: TextAlign.center),
      ],
    );

    final form = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const TextField(decoration: InputDecoration(labelText: 'Email')),
        const SizedBox(height: 16),
        const TextField(
          obscureText: true,
          decoration: InputDecoration(labelText: 'Password'),
        ),
        const SizedBox(height: 16),
        FilledButton(onPressed: () {}, child: const Text('Login')),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 700) {
          return Row(
            children: [
              const Expanded(child: brand),
              const SizedBox(width: 24),
              Expanded(child: form),
            ],
          );
        }

        return Column(children: [brand, const SizedBox(height: 24), form]);
      },
    );
  }
}
