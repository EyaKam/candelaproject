import 'package:flutter/material.dart';

class BasicFunctionPage extends StatefulWidget {
  @override
  _BasicFunctionPageState createState() => _BasicFunctionPageState();
}

class _BasicFunctionPageState extends State<BasicFunctionPage> {
  // Dropdown values
  String startStopOption = "Keypad control (LED off)";
  String motorDirection = "Same direction";
  String runningModeAtLowerLimit = "Running at lower limit frequency";
  String recoverOption = "No function";

  // Controllers for text fields
  final TextEditingController keypadMaxFreq = TextEditingController(text: "50.00");
  final TextEditingController maxOutputFreq = TextEditingController(text: "50.00");
  final TextEditingController upperLimitFreq = TextEditingController(text: "50.00");
  final TextEditingController lowerLimitFreq = TextEditingController(text: "0.00");
  final TextEditingController carrierFreq = TextEditingController(text: "6.0");
  final TextEditingController acceleratingTime1 = TextEditingController(text: "5.0");
  final TextEditingController deceleratingTime1 = TextEditingController(text: "5.0");

  // State variables for validation errors
  String keypadMaxFreqError = '';
  String maxOutputFreqError = '';
  String upperLimitFreqError = '';
  String lowerLimitFreqError = '';
  String carrierFreqError = '';
  String acceleratingTime1Error = '';
  String deceleratingTime1Error = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Basic function"),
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
            _buildDropdownCard(
              title: "Start/Stop Source Option\n(F0.01)",
              value: startStopOption,
              options: {
                "Keypad control (LED off)": "0",
                "Terminal control": "1",
                "Communication control (LED flashes)": "2",
              },
              onChanged: (value) {
                setState(() => startStopOption = value!);
              },
            ),
            _buildTextFieldCard(
              title: "Keypad Setting Maximum Frequency\n(F0.08)",
              controller: keypadMaxFreq,
              unit: "Hz",
              rangeText: "0.00～50.00 Hz",
              errorText: keypadMaxFreqError,
              onSave: () => _validateAndSave(
                controller: keypadMaxFreq,
                range: "0.00~50.00",
                setError: (error) => setState(() => keypadMaxFreqError = error),
              ),
            ),
            _buildDropdownCard(
              title: "Motor Rotation Direction\n(F0.09)",
              value: motorDirection,
              options: {
                "Same direction": "0",
                "Reverse direction": "1",
              },
              onChanged: (value) {
                setState(() => motorDirection = value!);
              },
            ),
            _buildTextFieldCard(
              title: "Maximum Output Frequency\n(F0.10)",
              controller: maxOutputFreq,
              unit: "Hz",
              rangeText: "50.00～320.00 Hz",
              errorText: maxOutputFreqError,
              onSave: () => _validateAndSave(
                controller: maxOutputFreq,
                range: "50.00~320.00",
                setError: (error) => setState(() => maxOutputFreqError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Upper Limit of Running Frequency\n(F0.12)",
              controller: upperLimitFreq,
              unit: "Hz",
              rangeText: "0.00～50.00 Hz",
              errorText: upperLimitFreqError,
              onSave: () => _validateAndSave(
                controller: upperLimitFreq,
                range: "0.00~50.00",
                setError: (error) => setState(() => upperLimitFreqError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Lower Limit of Running Frequency\n(F0.14)",
              controller: lowerLimitFreq,
              unit: "Hz",
              rangeText: "0.00～50.00 Hz",
              errorText: lowerLimitFreqError,
              onSave: () => _validateAndSave(
                controller: lowerLimitFreq,
                range: "0.00~50.00",
                setError: (error) => setState(() => lowerLimitFreqError = error),
              ),
            ),
            _buildDropdownCard(
              title: "Running Mode at Lower Limit of Running Frequency\n(F0.15)",
              value: runningModeAtLowerLimit,
              options: {
                "Running at lower limit frequency": "0",
                "Stop at lower limit frequency": "1",
              },
              onChanged: (value) {
                setState(() => runningModeAtLowerLimit = value!);
              },
            ),
            _buildTextFieldCard(
              title: "Carrier frequency\n(F0.16)",
              controller: carrierFreq,
              unit: "kHz",
              rangeText: "0.5～16.0 kHz",
              errorText: carrierFreqError,
              onSave: () => _validateAndSave(
                controller: carrierFreq,
                range: "0.5~16.0",
                setError: (error) => setState(() => carrierFreqError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Accelerating time 1\n(F0.18)",
              controller: acceleratingTime1,
              unit: "s",
              rangeText: "0.0～6500.0 s",
              errorText: acceleratingTime1Error,
              onSave: () => _validateAndSave(
                controller: acceleratingTime1,
                range: "0.0~6500.0",
                setError: (error) => setState(() => acceleratingTime1Error = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Decelerating time 1\n(F0.19)",
              controller: deceleratingTime1,
              unit: "s",
              rangeText: "0.0～6500.0 s",
              errorText: deceleratingTime1Error,
              onSave: () => _validateAndSave(
                controller: deceleratingTime1,
                range: "0.0~6500.0",
                setError: (error) => setState(() => deceleratingTime1Error = error),
              ),
            ),
            _buildDropdownCard(
              title: "Recover Option \n(F0.20)",
              value: recoverOption,
              options: {
                "No function": "0",
                "Restart after power failure": "1",
                "Recover after fault reset": "2",
              },
              onChanged: (value) {
                setState(() => recoverOption = value!);
              },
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
    final parsedValue = double.tryParse(value);

    final rangeParts = range.split('~');
    final minVal = double.tryParse(rangeParts[0]);
    final maxVal = double.tryParse(rangeParts[1]);

   if (value.isEmpty) {
    setError("Le champ est vide.");
    return;
  }

  // 2. Vérifie si la valeur est non numérique
  if (parsedValue == null) {
    setError("Valeur non numérique.");
    return;
  }

  // 3. Vérifie si la valeur est hors de la plage
  if (minVal != null && maxVal != null && (parsedValue < minVal || parsedValue > maxVal)) {
    setError("Valeur hors plage.");
    return;
  }

    // Clear any previous error on success
    setError("");

    // You can add your save logic here, e.g., calling an API or saving to a database
    print("Saving value: $value");
    
  }

  Widget _buildDropdownCard({
    required String title,
    required String value,
    required Map<String, String> options,
    required ValueChanged<String?> onChanged,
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
        child: Row(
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
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: value,
                        isExpanded: true,
                        selectedItemBuilder: (BuildContext context) {
                          return options.keys.map((opt) {
                            final code = options[opt];
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: Text("$code: $opt"),
                            );
                          }).toList();
                        },
                        items: options.keys.map((opt) {
                          final code = options[opt];
                          final isSelected = opt == value;
                          return DropdownMenuItem(
                            value: opt,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.transparent,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 3,
                                    height: 20,
                                    margin: const EdgeInsets.only(top: 2),
                                    decoration: BoxDecoration(
                                      color: isSelected ? Colors.blue : Colors.transparent,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      "$code: $opt",
                                      style: TextStyle(
                                        color: isSelected ? Colors.blue[700] : Colors.black,
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                        fontSize: 14,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.visible,
                                      softWrap: true,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  if (isSelected)
                                    Container(
                                      margin: const EdgeInsets.only(top: 2),
                                      child: Icon(
                                        Icons.check,
                                        color: Colors.blue,
                                        size: 16,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: onChanged,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                // Since this is a dropdown, no numeric validation is needed.
                print("Saving dropdown value: $value");
                
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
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
    keypadMaxFreq.dispose();
    maxOutputFreq.dispose();
    upperLimitFreq.dispose();
    lowerLimitFreq.dispose();
    carrierFreq.dispose();
    acceleratingTime1.dispose();
    deceleratingTime1.dispose();
    super.dispose();
  }
}