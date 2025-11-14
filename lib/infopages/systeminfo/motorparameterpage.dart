import 'package:flutter/material.dart';

class MotorParametersPage extends StatefulWidget {
  @override
  _MotorParametersPageState createState() => _MotorParametersPageState();
}

class _MotorParametersPageState extends State<MotorParametersPage> {
  // Controllers for text fields
  final TextEditingController motorRatedPower = TextEditingController(text: "2.2");
  final TextEditingController motorRatedVoltage = TextEditingController(text: "220");
  final TextEditingController motorRatedCurrent = TextEditingController(text: "9.60");
  final TextEditingController motorRatedFrequency = TextEditingController(text: "50.00");
  final TextEditingController motorRatedSpeed = TextEditingController(text: "1460");

  // State variables for validation errors
  String motorRatedPowerError = '';
  String motorRatedVoltageError = '';
  String motorRatedCurrentError = '';
  String motorRatedFrequencyError = '';
  String motorRatedSpeedError = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Motor parameters"),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 252, 250, 250),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTextFieldCard(
              title: "Motor rated power\n (F2.01)",
              controller: motorRatedPower,
              unit: "kw",
              rangeText: "0.1～400.0 kw",
              errorText: motorRatedPowerError,
              onSave: () => _validateAndSave(
                controller: motorRatedPower,
                range: "0.1~400.0",
                setError: (error) => setState(() => motorRatedPowerError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Motor rated voltage\n (F2.02)",
              controller: motorRatedVoltage,
              unit: "V",
              rangeText: "1～440 V",
              errorText: motorRatedVoltageError,
              onSave: () => _validateAndSave(
                controller: motorRatedVoltage,
                range: "1~440",
                setError: (error) => setState(() => motorRatedVoltageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Motor rated current\n (F2.03)",
              controller: motorRatedCurrent,
              unit: "A",
              rangeText: "0.01～655.35 A",
              errorText: motorRatedCurrentError,
              onSave: () => _validateAndSave(
                controller: motorRatedCurrent,
                range: "0.01~655.35",
                setError: (error) => setState(() => motorRatedCurrentError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Motor rated frequency\n (F2.04)",
              controller: motorRatedFrequency,
              unit: "Hz",
              rangeText: "0.01～50.00 Hz",
              errorText: motorRatedFrequencyError,
              onSave: () => _validateAndSave(
                controller: motorRatedFrequency,
                range: "0.01~50.00",
                setError: (error) => setState(() => motorRatedFrequencyError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Motor rated speed\n (F2.05)",
              controller: motorRatedSpeed,
              unit: "rpm",
              rangeText: "1～36000 rpm",
              errorText: motorRatedSpeedError,
              onSave: () => _validateAndSave(
                controller: motorRatedSpeed,
                range: "1~36000",
                setError: (error) => setState(() => motorRatedSpeedError = error),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _validateAndSave({
    required TextEditingController controller,
    required String range,
    required Function(String) setError,
  }) {
    final value = controller.text.trim();

    // 1. Vérifie si le champ est vide
    if (value.isEmpty) {
      setError("Le champ est vide.");
      return;
    }

    final parsedValue = double.tryParse(value);

    // 2. Vérifie si la valeur est non numérique
    if (parsedValue == null) {
      setError("Valeur non numérique.");
      return;
    }

    final rangeParts = range.split('~');
    final minVal = double.tryParse(rangeParts[0]);
    final maxVal = double.tryParse(rangeParts[1]);

    // 3. Vérifie si la valeur est hors de la plage
    if (minVal != null && maxVal != null && (parsedValue < minVal || parsedValue > maxVal)) {
      setError("Valeur hors plage.");
      return;
    }

    // Si tout est valide, efface les erreurs précédentes
    setError("");
    print("Saving value: $value");
    
    // Ajoutez ici votre logique de sauvegarde réelle si nécessaire
  }

  Widget _buildTextFieldCard({
    required String title,
    required TextEditingController controller,
    String? unit,
    String? rangeText,
    required String errorText,
    required VoidCallback onSave,
  }) {
    final RegExp codePattern = RegExp(r'\(F[0-9]+\.[0-9]+\)');
    final Match? match = codePattern.firstMatch(title);
    final String titlePart = match != null ? title.substring(0, match.start).trim() : title;
    final String codePart = match != null ? title.substring(match.start, match.end) : "";

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: titlePart,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            if (codePart.isNotEmpty)
                              TextSpan(
                                text: " $codePart",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.blue,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: controller,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: InputDecoration(
                                border: const OutlineInputBorder(),
                                hintText: controller.text,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                errorText: errorText.isEmpty ? null : errorText,
                              ),
                            ),
                          ),
                          if (unit != null) ...[
                            const SizedBox(width: 8),
                            Text(
                              unit,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (rangeText != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          rangeText,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.blue[600],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: onSave,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Save"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    motorRatedPower.dispose();
    motorRatedVoltage.dispose();
    motorRatedCurrent.dispose();
    motorRatedFrequency.dispose();
    motorRatedSpeed.dispose();
    super.dispose();
  }
}