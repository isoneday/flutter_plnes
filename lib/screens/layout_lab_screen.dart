import 'package:flutter/material.dart';

import '../widgets/product_summary_card.dart';
import '../widgets/section_card.dart';


class LayoutLabScreen extends StatefulWidget {
  const LayoutLabScreen({super.key});

  @override
  State<LayoutLabScreen> createState() => _LayoutLabScreenState();
}

class _LayoutLabScreenState extends State<LayoutLabScreen> {
  bool showOverflow = false;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: const Text('Layout Lab')),
      // ListView bisa di-scroll, sedangkan Column tidak
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Product Inventory',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          gap,
          const ProductSummaryCard(
            name: 'Flour A',
            currentStock: 18,
            minimumStock: 20,
          ),
          const ProductSummaryCard(
            name: 'Flour B',
            currentStock: 45,
            minimumStock: 20,
          ),
          const ProductSummaryCard(
            name: 'Flour C',
            currentStock: 0,
            minimumStock: 15,
          ),
          gap,
          const SectionCard(
            title: 'Step 17-20: Row, Column, Expanded',
            child: Row(
              children: [
                Icon(Icons.inventory_2, size: 40),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flour A',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text('Stock: 18 / 20'),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right),
              ],
            ),
          ),
          gap,
          SectionCard(
            title: 'Step 21: Expanded vs Flexible',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tight fit: kotak mengisi seluruh sisa ruang
                Row(
                  children: [
                    Expanded(child: _box('Expanded', Colors.blue)),
                    const Icon(Icons.star),
                  ],
                ),
                const SizedBox(height: 8),
                // Loose fit: kotak hanya selebar isinya
                Row(
                  children: [
                    Flexible(
                      child: _box('Flexible', Colors.orange),
                      fit: FlexFit.tight,
                    ),
                    const Icon(Icons.star),
                  ],
                ),
              ],
            ),
          ),
          gap,
          SectionCard(
            title: 'Step 26: Stack',
            child: SizedBox(
              height: 180,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  const Positioned(
                    left: 16,
                    bottom: 16,
                    child: Text(
                      'Field Service',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Positioned(right: 12, top: 12, child: Icon(Icons.star)),
                ],
              ),
            ),
          ),
          gap,
          SectionCard(
            title: 'Step 27-28: Overflow',
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Show overflow'),
                  value: showOverflow,
                  onChanged: (value) {
                    setState(() {
                      showOverflow = value;
                    });
                  },
                ),
                if (showOverflow)
                  // Sengaja salah: Text tidak diberi batas lebar
                  const Row(
                    children: [
                      Icon(Icons.info),
                      SizedBox(width: 12),
                      Text(_longText),
                    ],
                  )
                else
                  const Row(
                    children: [
                      Icon(Icons.info),
                      SizedBox(width: 12),
                      Expanded(child: Text(_longText)),
                    ],
                  ),
              ],
            ),
          ),
          gap,
          SectionCard(
            title: 'Bounded height',
            // Tanpa Expanded, ListView di dalam Column mendapat tinggi tak
            // terbatas: "Vertical viewport was given unbounded height"
            child: SizedBox(
              height: 140,
              child: Column(
                children: [
                  const Text('Header'),
                  Expanded(
                    child: ListView(
                      children: [
                        for (final item in ['A', 'B', 'C', 'D', 'E'])
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text('Item $item'),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          gap,
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.inventory_2),
              title: const Text('Step 30: ListTile'),
              subtitle: const Text('Stock: 18'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ),
          gap,
          SectionCard(
            title: 'Step 31: Button hierarchy',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Aksi Dokumen'),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.more_vert),
                          tooltip: 'Opsi lainnya',
                        ),
                      ],
                    ),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Primary Action'),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Elevated / Medium Emphasis'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Secondary Action'),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: null,
                      child: const Text('Low Emphasis (Disabled)'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _box(String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: color.withValues(alpha: 0.2),
      child: Text(label),
    );
  }
}

const _longText =
    'This is a very long text that might not fit inside the available '
    'horizontal space on a narrow screen, so it has to wrap inside the '
    'remaining width instead of being drawn past the edge of its Row.';
