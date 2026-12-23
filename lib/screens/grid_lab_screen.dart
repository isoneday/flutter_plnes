import 'package:flutter/material.dart';
 
class GridLabScreen extends StatelessWidget {
  const GridLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = ['Open', 'In Progress', 'Completed', 'Urgent'];

    return Scaffold(
      appBar: AppBar(title: const Text('Grid Lab')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          for (final item in items) Card(child: Center(child: Text(item))),
        ],
      ),
    );
  }
}
