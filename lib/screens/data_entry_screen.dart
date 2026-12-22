import 'package:flutter/material.dart';

class DataEntryScreen extends StatefulWidget {
  const DataEntryScreen({super.key});

  @override
  State<DataEntryScreen> createState() => _DataEntryScreenState();
}

class _DataEntryScreenState extends State<DataEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final requesterController = TextEditingController();
  final descriptionController = TextEditingController();

  String? priority;
  bool urgent = false;
  String workMode = 'Onsite';
  DateTime? targetDate;

  Future<void> pickDate() async {
    final now = DateTime.now();

    final selected = await showDatePicker(
      context: context,
      initialDate: targetDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );

    // null berarti user membatalkan picker
    if (selected == null || !mounted) {
      return;
    }

    setState(() {
      targetDate = selected;
    });
  }

  void submit() {
    final valid = _formKey.currentState?.validate() ?? false;

    if (!valid) {
      return;
    }

    final date = targetDate;

    if (date == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Target date is required')));

      return;
    }

    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          scrollable: true,
          title: const Text('Request Summary'),
          content: Text(
            'Title: ${titleController.text.trim()}\n'
            'Requester: ${requesterController.text.trim()}\n'
            'Priority: $priority\n'
            'Description: ${descriptionController.text.trim()}\n'
            'Urgent: $urgent\n'
            'Mode: $workMode\n'
            'Date: ${date.day}/${date.month}/${date.year}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
 
  void resetForm() {
    // reset() memicu onChanged dropdown, jadi state dikosongkan setelahnya
    _formKey.currentState?.reset();
    titleController.clear();
    requesterController.clear();
    descriptionController.clear();

    setState(() {
      priority = null;
      urgent = false;
      workMode = 'Onsite';
      targetDate = null;
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    requesterController.dispose();
    descriptionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final date = targetDate;

    return Scaffold(
      appBar: AppBar(title: const Text('Data Entry')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Form(
            key: _formKey,
            // SingleChildScrollView menjaga semua field tetap ter-mount,
            // sehingga validate() juga memeriksa field di luar layar
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Work Request',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Request Title',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Title is required';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: requesterController,
                    decoration: const InputDecoration(labelText: 'Requester'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Requester is required';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: priority,
                    decoration: const InputDecoration(labelText: 'Priority'),
                    items: const [
                      DropdownMenuItem(value: 'Low', child: Text('Low')),
                      DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                      DropdownMenuItem(value: 'High', child: Text('High')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        priority = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Priority is required';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: descriptionController,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Description is required';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Mark as urgent'),
                    value: urgent,
                    onChanged: (value) {
                      setState(() {
                        urgent = value ?? false;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  const Text('Work Mode'),
                  RadioGroup<String>(
                    groupValue: workMode,
                    onChanged: (value) {
                      if (value == null) {
                        return;
                      }

                      setState(() {
                        workMode = value;
                      });
                    },
                    child: const Column(
                      children: [
                        RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: Text('Onsite'),
                          value: 'Onsite',
                        ),
                        RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: Text('Remote'),
                          value: 'Remote',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    margin: EdgeInsets.zero,
                    child: ListTile(
                      title: const Text('Target Date'),
                      subtitle: Text(
                        date == null
                            ? 'Not selected'
                            : '${date.day}/${date.month}/${date.year}',
                      ),
                      trailing: const Icon(Icons.calendar_month),
                      onTap: pickDate,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: submit,
                    icon: const Icon(Icons.send),
                    label: const Text('Submit Request'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: resetForm,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
