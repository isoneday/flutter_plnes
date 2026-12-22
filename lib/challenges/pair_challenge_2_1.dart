import 'package:flutter/material.dart';

import '../widgets/section_card.dart';
import '../widgets/status_label.dart';

// satu state, satu event, satu setState per widget
class PairChallenge21 extends StatelessWidget {
  const PairChallenge21({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pair Challenge 2.1')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: 'Pair 1: Online / Offline',
            child: StatusToggle(
              onText: 'ONLINE',
              offText: 'OFFLINE',
              buttonText: 'Toggle Connection',
            ),
          ),
          SizedBox(height: 16),
          SectionCard(
            title: 'Pair 2: Active / Inactive',
            child: StatusToggle(
              onText: 'ACTIVE',
              offText: 'INACTIVE',
              buttonText: 'Toggle Activity',
            ),
          ),
          SizedBox(height: 16),
          SectionCard(title: 'Pair 3: Counter', child: CounterControl()),
          SizedBox(height: 16),
          SectionCard(
            title: 'Pair 4: Show / Hide Details',
            child: DetailsToggle(),
          ),
        ],
      ),
    );
  }
}

// setiap instance memiliki State sendiri
class StatusToggle extends StatefulWidget {
  final String onText;
  final String offText;
  final String buttonText;

  const StatusToggle({
    super.key,
    required this.onText,
    required this.offText,
    required this.buttonText,
  });

  @override
  State<StatusToggle> createState() => _StatusToggleState();
}

class _StatusToggleState extends State<StatusToggle> {
  bool isOn = true;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        StatusLabel(
          text: isOn ? widget.onText : widget.offText,
          color: isOn ? Colors.green : Colors.red,
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              isOn = !isOn;
            });
          },
          child: Text(widget.buttonText),
        ),
      ],
    );
  }
}

class CounterControl extends StatefulWidget {
  const CounterControl({super.key});

  @override
  State<CounterControl> createState() => _CounterControlState();
}

class _CounterControlState extends State<CounterControl> {
  int count = 0;

  void change(int delta) {
    setState(() {
      count += delta;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          // null membuat button disabled, sehingga count tidak negatif
          onPressed: count > 0 ? () => change(-1) : null,
          icon: const Icon(Icons.remove),
        ),
        Text('$count', style: Theme.of(context).textTheme.titleLarge),
        IconButton(onPressed: () => change(1), icon: const Icon(Icons.add)),
      ],
    );
  }
}

class DetailsToggle extends StatefulWidget {
  const DetailsToggle({super.key});

  @override
  State<DetailsToggle> createState() => _DetailsToggleState();
}

class _DetailsToggleState extends State<DetailsToggle> {
  bool showDetails = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton(
          onPressed: () {
            setState(() {
              showDetails = !showDetails;
            });
          },
          child: Text(showDetails ? 'Hide Details' : 'Show Details'),
        ),
        if (showDetails) const Text('Inspection Area A, 09.00 - 10.30'),
      ],
    );
  }
}
