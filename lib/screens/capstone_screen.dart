import 'package:flutter/material.dart';

import '../widgets/metric_card.dart';
import '../widgets/metric_grid.dart';
import '../widgets/section_card.dart';

class CapstoneScreen extends StatefulWidget {
  const CapstoneScreen({super.key});

  @override
  State<CapstoneScreen> createState() => _CapstoneScreenState();
}

class _CapstoneScreenState extends State<CapstoneScreen> {
  final _formKey = GlobalKey<FormState>();
  final noteController = TextEditingController();

  int openTasks = 5;
  int completedTasks = 14;
  String? lastNote;

  // Menyelesaikan satu task dan menyimpan catatan hariannya
  void completeTask() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) {
      return;
    }

    setState(() {
      openTasks--;
      completedTasks++;
      lastNote = noteController.text.trim();
    });
    noteController.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Task completed')));
  }

  @override
  void dispose() {
    noteController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final summary = Column(
      children: [
        const Card(
          margin: EdgeInsets.zero,
          child: ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Iswandi Saputra'),
            subtitle: Text('Mobile Application Developer'),
          ),
        ),
        const SizedBox(height: 16),
        MetricGrid(
          children: [
            MetricCard(
              label: 'Open Tasks',
              value: '$openTasks',
              icon: Icons.inbox,
              color: Colors.blue,
            ),
            MetricCard(
              label: 'Completed',
              value: '$completedTasks',
              icon: Icons.check_circle,
              color: Colors.green,
            ),
          ],
        ),
      ],
    );

    final noteForm = SectionCard(
      title: 'Daily Note',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: noteController,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Daily note',
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Daily note is required';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: openTasks > 0 ? completeTask : null,
              icon: const Icon(Icons.check),
              label: const Text('Complete Task'),
            ),
            if (lastNote != null) ...[
              const SizedBox(height: 16),
              Text('Last note: $lastNote'),
            ],
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Field Service Summary')),
      // LayoutBuilder: keputusan bergantung pada ruang dari parent
      // 800: di bawahnya, dua kolom membuat form terasa sempit
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 800;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: summary),
                      const SizedBox(width: 16),
                      Expanded(child: noteForm),
                    ],
                  )
                : Column(
                    children: [summary, const SizedBox(height: 16), noteForm],
                  ),
          );
        },
      ),
    );
  }
}
