import 'package:flutter/material.dart';

// grid metric dengan jumlah kolom mengikuti lebar parent.
// Guide memakai `childAspectRatio: 3.2` untuk satu kolom. Pada layar ponsel
// (lebar konten sekitar 328) tinggi card menjadi sekitar 102, lebih kecil dari
// isinya, sehingga Column overflow. `mainAxisExtent` memberi tinggi
// berdasarkan isi card, bukan berdasarkan lebar layar
class MetricGrid extends StatelessWidget {
  final List<Widget> children;

  const MetricGrid({super.key, required this.children});

  static int columnsFor(double width) {
    if (width >= 1000) {
      return 4;
    }

    return width >= 600 ? 2 : 1;
  }

  @override
  Widget build(BuildContext context) {
    // 76 = icon, padding, dan margin; 60 = dua baris text yang ikut text scale.
    final cardHeight = 76 + MediaQuery.textScalerOf(context).scale(60);

    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columnsFor(constraints.maxWidth),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: cardHeight,
          ),
          children: children,
        );
      },
    );
  }
}
