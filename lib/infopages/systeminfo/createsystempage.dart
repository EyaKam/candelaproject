import 'package:flutter/material.dart';
import '/models/system.dart';

class CreateSystemPage extends StatefulWidget {
  const CreateSystemPage({super.key});

  @override
  State<CreateSystemPage> createState() => _CreateSystemPageState();
}

class _CreateSystemPageState extends State<CreateSystemPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  String _selectedStatus = "Normal";
  final TextEditingController _flowController = TextEditingController();
  final TextEditingController _energyController = TextEditingController();

  final List<String> _statusOptions = ["Normal", "Alarm", "Standby", "Offline"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Créer un nouveau système"),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 252, 250, 250),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Nom"),
                validator: (v) => v == null || v.isEmpty ? "Champ requis" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _typeController,
                decoration: const InputDecoration(labelText: "Type"),
                validator: (v) => v == null || v.isEmpty ? "Champ requis" : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                decoration: const InputDecoration(labelText: "État"),
                items: _statusOptions
                    .map((status) => DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedStatus = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _flowController,
                decoration: const InputDecoration(labelText: "Total Flow (m³)"),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v == null || double.tryParse(v) == null ? "Nombre requis" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _energyController,
                decoration: const InputDecoration(labelText: "Total Energy (kWh)"),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v == null || double.tryParse(v) == null ? "Nombre requis" : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newSystem = System(
                      name: _nameController.text,
                      type: _typeController.text,
                      status: _selectedStatus,
                      totalFlow: double.parse(_flowController.text),
                      totalEnergy: double.parse(_energyController.text),
                      createdAt: DateTime.now(),
                      operationFrequency: '0.0',
                      outputCurrent: '0.0',
                      operationTime: '0',
                      busVoltage: '0.0',
                      outputVoltage: '0.0',
                      errorCode: '',
                      realTimePower: '0.0',
                    );
                    Navigator.pop(context, newSystem);
                  }
                },
                child: const Text("Enregistrer"),
                style: ElevatedButton.styleFrom(
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  backgroundColor: const Color(0xFF3A82F7),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}