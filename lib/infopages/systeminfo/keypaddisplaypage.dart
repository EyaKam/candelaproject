import 'package:flutter/material.dart';

class KeypadDisplayPage extends StatefulWidget {
  const KeypadDisplayPage({super.key});

  @override
  _KeypadDisplayPageState createState() => _KeypadDisplayPageState();
}

class _KeypadDisplayPageState extends State<KeypadDisplayPage> {
  // Controllers pour les champs de texte
  final TextEditingController igbtTempController = TextEditingController(text: "0");
  final TextEditingController rectifierTempController = TextEditingController(text: "36");
  final TextEditingController runningTimeController = TextEditingController(text: "1882");
  final TextEditingController softwareVersionController = TextEditingController(text: "3.017");
  final TextEditingController powerOnTimeController = TextEditingController(text: "2074");

  // Variables d'état pour les erreurs de validation
  String igbtTempError = '';
  String rectifierTempError = '';
  String runningTimeError = '';
  String softwareVersionError = '';
  String powerOnTimeError = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Keypad and display"),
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
              title: "IGBT heat sink temperature\n(F7.08)",
              controller: igbtTempController,
              unit: "°C",
              rangeText: "0~999 °C",
              errorText: igbtTempError,
              onSave: () => _validateAndSave(
                controller: igbtTempController,
                range: "0~999",
                setError: (error) => setState(() => igbtTempError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Rectifier bridge heat sink temperature\n(F7.07)",
              controller: rectifierTempController,
              unit: "°C",
              rangeText: "0~999 °C",
              errorText: rectifierTempError,
              onSave: () => _validateAndSave(
                controller: rectifierTempController,
                range: "0~999",
                setError: (error) => setState(() => rectifierTempError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Accumulated running time\n(F7.09)",
              controller: runningTimeController,
              unit: "h",
              rangeText: "0~65535 h",
              errorText: runningTimeError,
              onSave: () => _validateAndSave(
                controller: runningTimeController,
                range: "0~65535",
                setError: (error) => setState(() => runningTimeError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Software version\n(F7.11)",
              controller: softwareVersionController,
              unit: "",
              rangeText: "0~65.54",
              errorText: softwareVersionError,
              onSave: () => _validateAndSave(
                controller: softwareVersionController,
                range: "0~65.54",
                setError: (error) => setState(() => softwareVersionError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Accumulated power-on time\n(F7.13)",
              controller: powerOnTimeController,
              unit: "h",
              rangeText: "0~65535 h",
              errorText: powerOnTimeError,
              onSave: () => _validateAndSave(
                controller: powerOnTimeController,
                range: "0~65535",
                setError: (error) => setState(() => powerOnTimeError = error),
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
                                text: "\n$codePart",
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
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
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
                          if (unit != null && unit.isNotEmpty) ...[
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
                      if (rangeText != null && rangeText.isNotEmpty) ...[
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
    igbtTempController.dispose();
    rectifierTempController.dispose();
    runningTimeController.dispose();
    softwareVersionController.dispose();
    powerOnTimeController.dispose();
    super.dispose();
  }
}