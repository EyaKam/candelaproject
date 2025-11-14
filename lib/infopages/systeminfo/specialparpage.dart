import 'package:flutter/material.dart';

class SpecialParametersPage extends StatefulWidget {
  @override
  _SpecialParametersPageState createState() => _SpecialParametersPageState();
}

class _SpecialParametersPageState extends State<SpecialParametersPage> {
  // Dropdown values
  String mpptVoltageSetting = "MPPT tracking";
  String solarPumpControllerFunction = "Valid";
  String autoStartFunction = "Valid";

  // Controllers for text fields
  final TextEditingController mpptVoltageKeypadSetting =
      TextEditingController(text: "85.0");
  final TextEditingController weakLightDetectionDelay =
      TextEditingController(text: "100.0");
  final TextEditingController weakLightRestartDelay =
      TextEditingController(text: "600.0");
  final TextEditingController mpptInitialVoltageReference =
      TextEditingController(text: "81.0");
  final TextEditingController pvOpenCircuitVoltage =
      TextEditingController(text: "360.0");
  final TextEditingController autoStartDelayTime =
      TextEditingController(text: "10.0");
  final TextEditingController mpptInitialValueAdjustmentRange =
      TextEditingController(text: "0.0");
  final TextEditingController softwareDryRunDetectionDelay =
      TextEditingController(text: "0.0");
  final TextEditingController softwareDryRunDetectionFrequency =
      TextEditingController(text: "45.00");
  final TextEditingController softwareDryRunDetectionCurrentPercentage =
      TextEditingController(text: "40.0");
  final TextEditingController dryRunRestartDelay =
      TextEditingController(text: "20");
  final TextEditingController lowerLimitOfMpptVoltage =
      TextEditingController(text: "85.0");
  final TextEditingController upperLimitOfMpptVoltage =
      TextEditingController(text: "120.0");
  final TextEditingController lowerLimitOfMpptOutputFrequency =
      TextEditingController(text: "60.0");
  final TextEditingController upperLimitOfMpptOutputFrequency =
      TextEditingController(text: "100.0");
  final TextEditingController mpptFastFrequencyDownRate =
      TextEditingController(text: "20");
  final TextEditingController mpptFastFrequencyDownTime =
      TextEditingController(text: "0.5");
  final TextEditingController initialValueOfMpptStartupDisturbanceVoltage =
      TextEditingController(text: "10.0");
  final TextEditingController mpptGivenVoltage =
      TextEditingController(text: "330.0");
  final TextEditingController mpptEnableVoltage =
      TextEditingController(text: "292.8");
  final TextEditingController mpptOpenCircuitVoltage =
      TextEditingController(text: "344.5");
  final TextEditingController mpptRunSymbol = TextEditingController(text: "0");
  final TextEditingController mpptIncrementVoltage =
      TextEditingController(text: "0");

  // State variables for validation errors
  String mpptVoltageKeypadSettingError = '';
  String weakLightDetectionDelayError = '';
  String weakLightRestartDelayError = '';
  String mpptInitialVoltageReferenceError = '';
  String pvOpenCircuitVoltageError = '';
  String autoStartDelayTimeError = '';
  String mpptInitialValueAdjustmentRangeError = '';
  String softwareDryRunDetectionDelayError = '';
  String softwareDryRunDetectionFrequencyError = '';
  String softwareDryRunDetectionCurrentPercentageError = '';
  String dryRunRestartDelayError = '';
  String lowerLimitOfMpptVoltageError = '';
  String upperLimitOfMpptVoltageError = '';
  String lowerLimitOfMpptOutputFrequencyError = '';
  String upperLimitOfMpptOutputFrequencyError = '';
  String mpptFastFrequencyDownRateError = '';
  String mpptFastFrequencyDownTimeError = '';
  String initialValueOfMpptStartupDisturbanceVoltageError = '';
  String mpptGivenVoltageError = '';
  String mpptEnableVoltageError = '';
  String mpptOpenCircuitVoltageError = '';
  String mpptRunSymbolError = '';
  String mpptIncrementVoltageError = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Special parameters of solar water ..."),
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
              title: "Solar pump controller function\n(FD.00)",
              value: solarPumpControllerFunction,
              options: {
                "Invalid": "0",
                "Valid": "1",
              },
              onChanged: (value) {
                setState(() => solarPumpControllerFunction = value!);
              },
            ),
            _buildDropdownCard(
              title: "MPPT voltage setting selection\n(FD.01)",
              value: mpptVoltageSetting,
              options: {
                "Keypad given": "0",
                "MPPT tracking": "1",
              },
              onChanged: (value) {
                setState(() => mpptVoltageSetting = value!);
              },
            ),
            _buildTextFieldCard(
              title: "MPPT voltage keypad setting\n(FD.02)",
              controller: mpptVoltageKeypadSetting,
              unit: "V",
              rangeText: "85.0～120.0 V",
              errorText: mpptVoltageKeypadSettingError,
              onSave: () => _validateAndSave(
                controller: mpptVoltageKeypadSetting,
                range: "85.0~120.0",
                setError: (error) =>
                    setState(() => mpptVoltageKeypadSettingError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Weak light detection delay\n(FD.03)",
              controller: weakLightDetectionDelay,
              unit: "s",
              rangeText: "0.0～1000.0 s",
              errorText: weakLightDetectionDelayError,
              onSave: () => _validateAndSave(
                controller: weakLightDetectionDelay,
                range: "0.0~1000.0",
                setError: (error) =>
                    setState(() => weakLightDetectionDelayError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Weak light restart delay\n(FD.04)",
              controller: weakLightRestartDelay,
              unit: "s",
              rangeText: "0.0～3600.0 s",
              errorText: weakLightRestartDelayError,
              onSave: () => _validateAndSave(
                controller: weakLightRestartDelay,
                range: "0.0~3600.0",
                setError: (error) =>
                    setState(() => weakLightRestartDelayError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT initial voltage reference\n(FD.05)",
              controller: mpptInitialVoltageReference,
              unit: "%",
              rangeText: "70.0～100.0 %",
              errorText: mpptInitialVoltageReferenceError,
              onSave: () => _validateAndSave(
                controller: mpptInitialVoltageReference,
                range: "70.0~100.0",
                setError: (error) =>
                    setState(() => mpptInitialVoltageReferenceError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "PV open circuit voltage\n(FD.06)",
              controller: pvOpenCircuitVoltage,
              unit: "V",
              rangeText: "250.0～800.0 V",
              errorText: pvOpenCircuitVoltageError,
              onSave: () => _validateAndSave(
                controller: pvOpenCircuitVoltage,
                range: "250.0~800.0",
                setError: (error) =>
                    setState(() => pvOpenCircuitVoltageError = error),
              ),
            ),
            _buildDropdownCard(
              title: "Auto-start function\n(FD.07)",
              value: autoStartFunction,
              options: {
                "Invalid": "0",
                "Valid": "1",
              },
              onChanged: (value) {
                setState(() => autoStartFunction = value!);
              },
            ),
            _buildTextFieldCard(
              title: "Auto-start delay time\n(FD.08)",
              controller: autoStartDelayTime,
              unit: "s",
              rangeText: "0.0～100.0 s",
              errorText: autoStartDelayTimeError,
              onSave: () => _validateAndSave(
                controller: autoStartDelayTime,
                range: "0.0~100.0",
                setError: (error) =>
                    setState(() => autoStartDelayTimeError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT initial value adjustment range\n(FD.09)",
              controller: mpptInitialValueAdjustmentRange,
              unit: "V",
              rangeText: "0.0～50.0 V",
              errorText: mpptInitialValueAdjustmentRangeError,
              onSave: () => _validateAndSave(
                controller: mpptInitialValueAdjustmentRange,
                range: "0.0~50.0",
                setError: (error) => setState(
                    () => mpptInitialValueAdjustmentRangeError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Software Dry Run Detection Delay\n(FD.10)",
              controller: softwareDryRunDetectionDelay,
              unit: "s",
              rangeText: "0.0～3600.0 s",
              errorText: softwareDryRunDetectionDelayError,
              onSave: () => _validateAndSave(
                controller: softwareDryRunDetectionDelay,
                range: "0.0~3600.0",
                setError: (error) =>
                    setState(() => softwareDryRunDetectionDelayError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Software Dry Run Detection Frequency\n(FD.11)",
              controller: softwareDryRunDetectionFrequency,
              unit: "Hz",
              rangeText: "1.00～40.00 Hz",
              errorText: softwareDryRunDetectionFrequencyError,
              onSave: () => _validateAndSave(
                controller: softwareDryRunDetectionFrequency,
                range: "1.00~40.00",
                setError: (error) => setState(
                    () => softwareDryRunDetectionFrequencyError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Software Dry Run Detection Current Percentage\n(FD.12)",
              controller: softwareDryRunDetectionCurrentPercentage,
              unit: "%",
              rangeText: "0.0～100.0 %",
              errorText: softwareDryRunDetectionCurrentPercentageError,
              onSave: () => _validateAndSave(
                controller: softwareDryRunDetectionCurrentPercentage,
                range: "0.0~100.0",
                setError: (error) => setState(() =>
                    softwareDryRunDetectionCurrentPercentageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Dry Run Restart Delay\n(FD.13)",
              controller: dryRunRestartDelay,
              unit: "min",
              rangeText: "0～9000 min",
              errorText: dryRunRestartDelayError,
              onSave: () => _validateAndSave(
                controller: dryRunRestartDelay,
                range: "0~9000",
                setError: (error) =>
                    setState(() => dryRunRestartDelayError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Lower Limit of MPPT Voltage\n(FD.14)",
              controller: lowerLimitOfMpptVoltage,
              unit: "V",
              rangeText: "250.0～120.0 V",
              errorText: lowerLimitOfMpptVoltageError,
              onSave: () => _validateAndSave(
                controller: lowerLimitOfMpptVoltage,
                range: "250.0~120.0",
                setError: (error) =>
                    setState(() => lowerLimitOfMpptVoltageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Upper Limit of MPPT Voltage\n(FD.15)",
              controller: upperLimitOfMpptVoltage,
              unit: "V",
              rangeText: "85.0～800.0 V",
              errorText: upperLimitOfMpptVoltageError,
              onSave: () => _validateAndSave(
                controller: upperLimitOfMpptVoltage,
                range: "85.0~800.0",
                setError: (error) =>
                    setState(() => upperLimitOfMpptVoltageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Lower Limit of MPPT Output Frequency\n(FD.16)",
              controller: lowerLimitOfMpptOutputFrequency,
              unit: "%",
              rangeText: "0.0～100.0 %",
              errorText: lowerLimitOfMpptOutputFrequencyError,
              onSave: () => _validateAndSave(
                controller: lowerLimitOfMpptOutputFrequency,
                range: "0.0~100.0",
                setError: (error) => setState(
                    () => lowerLimitOfMpptOutputFrequencyError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "Upper Limit of MPPT Output Frequency\n(FD.17)",
              controller: upperLimitOfMpptOutputFrequency,
              unit: "%",
              rangeText: "60.0～100.0 %",
              errorText: upperLimitOfMpptOutputFrequencyError,
              onSave: () => _validateAndSave(
                controller: upperLimitOfMpptOutputFrequency,
                range: "60.0~100.0",
                setError: (error) => setState(
                    () => upperLimitOfMpptOutputFrequencyError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT fast frequency down rate\n(FD.18)",
              controller: mpptFastFrequencyDownRate,
              rangeText: "0～200",
              errorText: mpptFastFrequencyDownRateError,
              onSave: () => _validateAndSave(
                controller: mpptFastFrequencyDownRate,
                range: "0~200",
                setError: (error) =>
                    setState(() => mpptFastFrequencyDownRateError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT fast frequency down time\n(FD.19)",
              controller: mpptFastFrequencyDownTime,
              unit: "s",
              rangeText: "0.0～6500 s",
              errorText: mpptFastFrequencyDownTimeError,
              onSave: () => _validateAndSave(
                controller: mpptFastFrequencyDownTime,
                range: "0.0~6500",
                setError: (error) =>
                    setState(() => mpptFastFrequencyDownTimeError = error),
              ),
            ),
            _buildTextFieldCard(
              title:
                  "Initial value of MPPT startup disturbance voltage\n(FD.20)",
              controller: initialValueOfMpptStartupDisturbanceVoltage,
              unit: "V",
              rangeText: "1.0～20.0 V",
              errorText: initialValueOfMpptStartupDisturbanceVoltageError,
              onSave: () => _validateAndSave(
                controller: initialValueOfMpptStartupDisturbanceVoltage,
                range: "1.0~20.0",
                setError: (error) => setState(() =>
                    initialValueOfMpptStartupDisturbanceVoltageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT given voltage\n(FD.21)",
              controller: mpptGivenVoltage,
              unit: "V",
              rangeText: "0.0～1000.0 V",
              errorText: mpptGivenVoltageError,
              onSave: () => _validateAndSave(
                controller: mpptGivenVoltage,
                range: "0.0~1000.0",
                setError: (error) =>
                    setState(() => mpptGivenVoltageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT enable voltage\n(FD.22)",
              controller: mpptEnableVoltage,
              unit: "V",
              rangeText: "0.0～1000.0 V",
              errorText: mpptEnableVoltageError,
              onSave: () => _validateAndSave(
                controller: mpptEnableVoltage,
                range: "0.0~1000.0",
                setError: (error) =>
                    setState(() => mpptEnableVoltageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT open circuit voltage\n(FD.23)",
              controller: mpptOpenCircuitVoltage,
              unit: "V",
              rangeText: "0.0～1000.0 V",
              errorText: mpptOpenCircuitVoltageError,
              onSave: () => _validateAndSave(
                controller: mpptOpenCircuitVoltage,
                range: "0.0~1000.0",
                setError: (error) =>
                    setState(() => mpptOpenCircuitVoltageError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT run symbol\n(FD.24)",
              controller: mpptRunSymbol,
              rangeText: "0～1",
              errorText: mpptRunSymbolError,
              onSave: () => _validateAndSave(
                controller: mpptRunSymbol,
                range: "0~1",
                setError: (error) => setState(() => mpptRunSymbolError = error),
              ),
            ),
            _buildTextFieldCard(
              title: "MPPT increment voltage\n(FD.25)",
              controller: mpptIncrementVoltage,
              unit: "V",
              rangeText: "0～5 V",
              errorText: mpptIncrementVoltageError,
              onSave: () => _validateAndSave(
                controller: mpptIncrementVoltage,
                range: "0~5",
                setError: (error) =>
                    setState(() => mpptIncrementVoltageError = error),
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
    final parsedValue = double.tryParse(value);

    final rangeParts = range.split('~');
    final minVal = double.tryParse(rangeParts[0]);
    final maxVal = double.tryParse(rangeParts[1]);

    if (value.isEmpty) {
      setError("Le champ est vide.");
      return;
    }

    if (parsedValue == null) {
      setError("Valeur non numérique.");
      return;
    }

    if (minVal != null &&
        maxVal != null &&
        (parsedValue < minVal || parsedValue > maxVal)) {
      setError("Valeur hors plage.");
      return;
    }

    // Clear any previous error on success
    setError("");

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

    final String titlePart =
        match != null ? title.substring(0, match.start).trim() : title;
    final String codePart =
        match != null ? title.substring(match.start, match.end) : "";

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
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 4),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.blue.withOpacity(0.1)
                                    : Colors.transparent,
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
                                      color: isSelected
                                          ? Colors.blue
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      "$code: $opt",
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.blue[700]
                                            : Colors.black,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.normal,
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
    final String titlePart =
        match != null ? title.substring(0, match.start).trim() : title;
    final String codePart =
        match != null ? title.substring(match.start, match.end) : "";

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
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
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
    mpptVoltageKeypadSetting.dispose();
    weakLightDetectionDelay.dispose();
    weakLightRestartDelay.dispose();
    mpptInitialVoltageReference.dispose();
    pvOpenCircuitVoltage.dispose();
    autoStartDelayTime.dispose();
    mpptInitialValueAdjustmentRange.dispose();
    softwareDryRunDetectionDelay.dispose();
    softwareDryRunDetectionFrequency.dispose();
    softwareDryRunDetectionCurrentPercentage.dispose();
    dryRunRestartDelay.dispose();
    lowerLimitOfMpptVoltage.dispose();
    upperLimitOfMpptVoltage.dispose();
    lowerLimitOfMpptOutputFrequency.dispose();
    upperLimitOfMpptOutputFrequency.dispose();
    mpptFastFrequencyDownRate.dispose();
    mpptFastFrequencyDownTime.dispose();
    initialValueOfMpptStartupDisturbanceVoltage.dispose();
    mpptGivenVoltage.dispose();
    mpptEnableVoltage.dispose();
    mpptOpenCircuitVoltage.dispose();
    mpptRunSymbol.dispose();
    mpptIncrementVoltage.dispose();
    super.dispose();
  }
}