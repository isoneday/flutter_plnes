import 'package:flutter/material.dart';

import '../widgets/status_label.dart';

//StatefulWidget, setState, dan lifecycle.
class WidgetFundamentalsScreen extends StatefulWidget {
  const WidgetFundamentalsScreen({super.key});

  @override
  State<WidgetFundamentalsScreen> createState() =>
      _WidgetFundamentalsScreenState();
}

class _WidgetFundamentalsScreenState extends State<WidgetFundamentalsScreen> {
  bool isAvailable = true;
  int count = 0;

  @override
  void initState() {
    super.initState();

    debugPrint('Widget Fundamentals initState');
  }

  @override
  void dispose() {
    debugPrint('Widget Fundamentals dispose');

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // aktifkan untuk mengamati rebuild setelah setState
    // debugPrint('WidgetFundamentalsScreen build');

    return Scaffold(
      appBar: AppBar(title: const Text('Widget Fundamentals')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StatusLabel(
              text: isAvailable ? 'AVAILABLE' : 'NOT AVAILABLE',
              color: isAvailable ? Colors.green : Colors.red,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isAvailable = !isAvailable;
                });
              },
              child: const Text('Toggle Availability'),
            ),
            const SizedBox(height: 24),
            Text('Count: $count'),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (count > 0) {
                        count--;
                      }
                    });
                  },
                  icon: const Icon(Icons.remove),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      count++;
                    });
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
