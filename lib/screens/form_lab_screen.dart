import 'package:flutter/material.dart';
 
class FormLabScreen extends StatefulWidget {
  const FormLabScreen({super.key});

  @override
  State<FormLabScreen> createState() => _FormLabScreenState();
}

class _FormLabScreenState extends State<FormLabScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final descriptionController = TextEditingController();

  bool obscurePassword = true;
  String? selectedPriority;
  bool isUrgent = false;
  String workMode = 'Onsite';
  DateTime? targetDate;

  Future<void> pickTargetDate() async {
    final now = DateTime.now();

    final result = await showDatePicker(
      context: context,
      initialDate: targetDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );

    // null berarti user membatalkan picker
    if (result == null || !mounted) {
      return;
    }

    setState(() {
      targetDate = result;
    });
  }

  void submitForm() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) {
      return;
    }

    if (targetDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Target date is required')));

      return;
    }

    final summary =
        'Name: ${nameController.text.trim()}\n'
        'Email: ${emailController.text.trim()}\n'
        'Priority: $selectedPriority\n'
        'Urgent: $isUrgent\n'
        'Mode: $workMode';

    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          scrollable: true,
          title: const Text('Valid Form'),
          content: Text(summary),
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

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    descriptionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final date = targetDate;

    return Scaffold(
      appBar: AppBar(title: const Text('Form Lab')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth >= 700
              ? 620.0
              : double.infinity;

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Form(
                key: _formKey,
                // Bukan ListView: semua field harus tetap ter-mount agar
                // validate() memeriksa field yang sedang di luar layar
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Requester Name',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Name is required';
                          }

                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(labelText: 'Email'),
                        validator: (value) {
                          final text = value?.trim() ?? '';

                          if (text.isEmpty) {
                            return 'Email is required';
                          }

                          if (!text.contains('@')) {
                            return 'Enter a valid email';
                          }

                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: passwordController,
                        obscureText: obscurePassword,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                obscurePassword = !obscurePassword;
                              });
                            },
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Minimum 6 characters';
                          }

                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: selectedPriority,
                        decoration: const InputDecoration(
                          labelText: 'Priority',
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Low', child: Text('Low')),
                          DropdownMenuItem(
                            value: 'Medium',
                            child: Text('Medium'),
                          ),
                          DropdownMenuItem(value: 'High', child: Text('High')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedPriority = value;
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
                        value: isUrgent,
                        onChanged: (value) {
                          setState(() {
                            isUrgent = value ?? false;
                          });
                        },
                      ),
                      // RadioGroup menggantikan groupValue/onChanged pada
                      // RadioListTile yang sudah deprecated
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
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Target Date'),
                        subtitle: Text(
                          date == null
                              ? 'Not selected'
                              : '${date.day}/${date.month}/${date.year}',
                        ),
                        trailing: const Icon(Icons.calendar_month),
                        onTap: pickTargetDate,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: submitForm,
                        child: const Text('Submit Request'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
