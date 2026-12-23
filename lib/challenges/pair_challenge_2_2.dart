import 'package:flutter/material.dart';

//  layout
class PairChallenge22 extends StatelessWidget {
  const PairChallenge22({super.key});

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: const Text('Pair Challenge 2.2')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Pair 1: Compact Product List Row'),
          CompactProductRow(name: 'Flour A', stock: 18),
          CompactProductRow(
            name: 'Premium whole wheat flour with a very long product name',
            stock: 45,
          ),
          gap,
          Text('Pair 2: Dashboard Metric Tile'),
          DashboardMetricTile(
            icon: Icons.inbox,
            value: '12',
            label: 'Open Requests',
          ),
          gap,
          Text('Pair 3: Profile Header Card'),
          ProfileHeaderCard(
            name: 'Iswandi Saputra',
            role: 'Mobile Application Developer',
          ),
          gap,
          Text('Pair 4: Two-column Info Panel'),
          TwoColumnInfoPanel(
            leftLabel: 'Location',
            leftValue: 'Jakarta',
            rightLabel: 'Department',
            rightValue: 'IT Development',
          ),
        ],
      ),
    );
  }
}

// Row dengan icon dan stok berukuran tetap; nama mengisi sisa ruang
class CompactProductRow extends StatelessWidget {
  final String name;
  final int stock;

  const CompactProductRow({super.key, required this.name, required this.stock});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.inventory_2),
          const SizedBox(width: 12),
          Expanded(
            child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 12),
          Text('$stock pcs'),
        ],
      ),
    );
  }
}

// Tinggi mengikuti isi, jadi aman langsung di dalam ListView
class DashboardMetricTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const DashboardMetricTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(value, style: Theme.of(context).textTheme.headlineMedium),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class ProfileHeaderCard extends StatelessWidget {
  final String name;
  final String role;

  const ProfileHeaderCard({super.key, required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(radius: 32, child: Icon(Icons.person)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(role),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TwoColumnInfoPanel extends StatelessWidget {
  final String leftLabel;
  final String leftValue;
  final String rightLabel;
  final String rightValue;

  const TwoColumnInfoPanel({
    super.key,
    required this.leftLabel,
    required this.leftValue,
    required this.rightLabel,
    required this.rightValue,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _infoCard(leftLabel, leftValue)),
        const SizedBox(width: 8),
        Expanded(child: _infoCard(rightLabel, rightValue)),
      ],
    );
  }

  Widget _infoCard(String label, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
