import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Form Practice 01',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const FormPracticePage(),
    );
  }
}

class FormPracticePage extends StatefulWidget {
  const FormPracticePage({super.key});

  @override
  State<FormPracticePage> createState() => _FormPracticePageState();
}

class _FormPracticePageState extends State<FormPracticePage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers to manage text and clear fields
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _rollController = TextEditingController();
  final TextEditingController _regController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _aboutController = TextEditingController();

  // Dropdown and Radio state
  String? _selectedBloodGroup;
  String _selectedGender = 'Male';

  // List for blood groups
  final List<String> _bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-',
    'AB+',
    'AB-'
  ];

  // Variables to hold submitted data for display
  Map<String, String>? _submittedData;

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        // Capture data
        _submittedData = {
          'Name': _nameController.text,
          'Roll': _rollController.text,
          'Reg No': _regController.text,
          'Blood Group': _selectedBloodGroup ?? 'Not Selected',
          'Gender': _selectedGender,
          'Phone': _phoneController.text,
          'About': _aboutController.text,
        };

        // Automatic Reset
        _formKey.currentState!.reset();
        _nameController.clear();
        _rollController.clear();
        _regController.clear();
        _phoneController.clear();
        _aboutController.clear();
        _selectedBloodGroup = null;
        _selectedGender = 'Male';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Practice 01')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  const SizedBox(height: 10),

                  // Layout Constraint: Roll and Registration side-by-side
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _rollController,
                          decoration: const InputDecoration(labelText: 'Roll'),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _regController,
                          decoration: const InputDecoration(
                              labelText: 'Registration Number'),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    value: _selectedBloodGroup,
                    decoration: const InputDecoration(labelText: 'Blood Group'),
                    items: _bloodGroups.map((group) {
                      return DropdownMenuItem(value: group, child: Text(group));
                    }).toList(),
                    onChanged: (val) =>
                        setState(() => _selectedBloodGroup = val),
                  ),
                  const SizedBox(height: 10),

                  const Text("Gender",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Radio(
                        value: 'Male',
                        groupValue: _selectedGender,
                        onChanged: (val) =>
                            setState(() => _selectedGender = val!),
                      ),
                      const Text("Male"),
                      Radio(
                        value: 'Female',
                        groupValue: _selectedGender,
                        onChanged: (val) =>
                            setState(() => _selectedGender = val!),
                      ),
                      const Text("Female"),
                    ],
                  ),

                  TextFormField(
                    controller: _phoneController,
                    decoration:
                        const InputDecoration(labelText: 'Phone Number'),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _aboutController,
                    decoration: const InputDecoration(labelText: 'About Me'),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _handleSubmit,
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(15)),
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ),

            const Divider(height: 40, thickness: 2),

            // Display area for submitted data
            if (_submittedData != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Submitted Data",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue)),
                    const SizedBox(height: 10),
                    ..._submittedData!.entries.map((e) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2.0),
                          child: Text("${e.key}: ${e.value}",
                              style: const TextStyle(fontSize: 15)),
                        )),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
