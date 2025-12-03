import 'package:flutter/material.dart';
import '../../models/fine.dart';

class AddFinePage extends StatefulWidget {
  const AddFinePage({super.key});

  @override
  State<AddFinePage> createState() => _AddFinePageState();
}

class _AddFinePageState extends State<AddFinePage> {
  final _formKey = GlobalKey<FormState>();
  final plateController = TextEditingController();
  final placeController = TextEditingController();
  String violation = 'Speeding';

  final List<String> violations = const [
    'Speeding',
    'Illegal Parking',
    'Red Light Violation',
    'No Seat Belt',
    'Using Mobile While Driving',
  ];

  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
  }

  @override
  void dispose() {
    plateController.dispose();
    placeController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final fine = Fine(
        plate: plateController.text.trim().toUpperCase(),
        violation: violation,
        place: placeController.text.trim(),
        dateTime: _now,
      );
      Navigator.of(context).pop(fine);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Register Fine'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF101424),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: plateController,
                      textCapitalization: TextCapitalization.characters,
                      decoration: const InputDecoration(
                        labelText: 'Car Plate',
                        prefixIcon: Icon(Icons.directions_car),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter car plate' : null,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: violation,
                      decoration: const InputDecoration(
                        labelText: 'Violation Type',
                        prefixIcon: Icon(Icons.warning_amber_rounded),
                      ),
                      items: violations
                          .map(
                            (v) => DropdownMenuItem<String>(
                              value: v,
                              child: Text(v),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => violation = value);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: placeController,
                      decoration: const InputDecoration(
                        labelText: 'Place',
                        prefixIcon: Icon(Icons.place_outlined),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Enter place' : null,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF151A2C),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.schedule,
                            size: 20,
                            color: scheme.secondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Date & Time: ${formatDateTime(_now)}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade300,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _save,
                        child: const Text('Save Fine'),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
