import 'package:flutter/material.dart';

import '../widgets/section_card.dart';

// empat variasi form
class PairChallenge24 extends StatelessWidget {
  const PairChallenge24({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pair Challenge 2.4')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: const Column(
              children: [
                SectionCard(title: 'Pair 1: Login', child: LoginForm()),
                SizedBox(height: 16),
                SectionCard(
                  title: 'Pair 2: Edit Employee Profile',
                  child: EmployeeEditForm(),
                ),
                SizedBox(height: 16),
                SectionCard(
                  title: 'Pair 3: Field Service Request',
                  child: ServiceRequestForm(),
                ),
                SizedBox(height: 16),
                SectionCard(
                  title: 'Pair 4: Inspection Report',
                  child: InspectionReportForm(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Membuat validator wajib isi untuk field bernama [label]
FormFieldValidator<String> _required(String label) {
  return (value) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }

    return null;
  };
}

String? _validateEmail(String? value) {
  final text = value?.trim() ?? '';

  if (text.isEmpty) {
    return 'Email is required';
  }

  return text.contains('@') ? null : 'Enter a valid email';
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;
  bool rememberMe = false;

  void submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    _showMessage(context, 'Login valid: ${emailController.text.trim()}');
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
            validator: _validateEmail,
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
                  obscurePassword ? Icons.visibility : Icons.visibility_off,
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
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Remember me'),
            value: rememberMe,
            onChanged: (value) {
              setState(() {
                rememberMe = value ?? false;
              });
            },
          ),
          const SizedBox(height: 8),
          FilledButton(onPressed: submit, child: const Text('Login')),
        ],
      ),
    );
  }
}

class EmployeeEditForm extends StatefulWidget {
  const EmployeeEditForm({super.key});

  @override
  State<EmployeeEditForm> createState() => _EmployeeEditFormState();
}

class _EmployeeEditFormState extends State<EmployeeEditForm> {
  final _formKey = GlobalKey<FormState>();

  // Form edit dimulai dari data yang sudah ada
  final nameController = TextEditingController(text: 'Iswandi Saputra');
  final emailController = TextEditingController(text: 'iswandi.saputra11@gmail.com');

  String department = 'IT Development';
  bool isActive = true;

  void submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    _showMessage(
      context,
      'Profile saved: ${nameController.text.trim()} / $department',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Full Name'),
            validator: _required('Full name'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Work Email'),
            validator: _validateEmail,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: department,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Department'),
            items: const [
              DropdownMenuItem(
                value: 'IT Development',
                child: Text('IT Development'),
              ),
              DropdownMenuItem(value: 'Operations', child: Text('Operations')),
            ],
            onChanged: (value) {
              if (value == null) {
                return;
              }

              setState(() {
                department = value;
              });
            },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(isActive ? 'Active' : 'Inactive'),
            value: isActive,
            onChanged: (value) {
              setState(() {
                isActive = value;
              });
            },
          ),
          const SizedBox(height: 8),
          FilledButton(onPressed: submit, child: const Text('Save Profile')),
        ],
      ),
    );
  }
}

class ServiceRequestForm extends StatefulWidget {
  const ServiceRequestForm({super.key});

  @override
  State<ServiceRequestForm> createState() => _ServiceRequestFormState();
}

class _ServiceRequestFormState extends State<ServiceRequestForm> {
  final _formKey = GlobalKey<FormState>();
  final locationController = TextEditingController();
  final issueController = TextEditingController();

  String? priority;
  bool isUrgent = false;

  void submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final prefix = isUrgent ? 'URGENT request' : 'Request';

    _showMessage(
      context,
      '$prefix sent: ${locationController.text.trim()} / $priority',
    );
  }

  @override
  void dispose() {
    locationController.dispose();
    issueController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: locationController,
            decoration: const InputDecoration(labelText: 'Location'),
            validator: _required('Location'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: issueController,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Issue'),
            validator: _required('Issue'),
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
            validator: _required('Priority'),
          ),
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
          const SizedBox(height: 8),
          FilledButton(onPressed: submit, child: const Text('Send Request')),
        ],
      ),
    );
  }
}

class InspectionReportForm extends StatefulWidget {
  const InspectionReportForm({super.key});

  @override
  State<InspectionReportForm> createState() => _InspectionReportFormState();
}

class _InspectionReportFormState extends State<InspectionReportForm> {
  final _formKey = GlobalKey<FormState>();
  final equipmentController = TextEditingController();
  final findingController = TextEditingController();

  String result = 'Pass';

  void submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    _showMessage(
      context,
      'Report saved: ${equipmentController.text.trim()} / $result',
    );
  }

  @override
  void dispose() {
    equipmentController.dispose();
    findingController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: equipmentController,
            decoration: const InputDecoration(labelText: 'Equipment'),
            validator: _required('Equipment'),
          ),
          const SizedBox(height: 16),
          RadioGroup<String>(
            groupValue: result,
            onChanged: (value) {
              if (value == null) {
                return;
              }

              setState(() {
                result = value;
              });
            },
            child: const Column(
              children: [
                RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Pass'),
                  value: 'Pass',
                ),
                RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Fail'),
                  value: 'Fail',
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: findingController,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Finding'),
            validator: (value) {
              return result == 'Fail' ? _required('Finding')(value) : null;
            },
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: submit, child: const Text('Save Report')),
        ],
      ),
    );
  }
}
