import 'package:flutter/material.dart';
import '/models/system.dart';
import '/infopages/systeminfo/statisticspage.dart';
import '/infopages/systeminfo/alarmrecordpage.dart';
import '/infopages/systeminfo/opdatapage.dart';
import '/infopages/systeminfo/debugpage.dart';

class SystemDetailsPage extends StatelessWidget {
  final System system;

  const SystemDetailsPage({super.key, required this.system});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(system.name),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        foregroundColor: Colors.black,
        backgroundColor:  const Color.fromARGB(255, 252, 250, 250),
        leading: const BackButton(),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            color: Colors.black,
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Signal / DTU state block
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF3A82F7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Signal intensity : None",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 4),
                        Text("DTU state : ${system.status}",
                            style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.restart_alt, size: 18),
                    label: const Text("Restart module"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF3A82F7),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      textStyle: const TextStyle(fontSize: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 🔹 Device Status & Frequency block
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _infoRow("Device status", system.status,
                      valueColor: _statusColor(system.status)),
                  const SizedBox(height: 12),
                  _infoRow("Current Frequency", "0.00 Hz",
                      valueStyle: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      // Utilisez un ElevatedButton pour le bouton OFF
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[300], // Fond gris
                          foregroundColor: Colors.black, // Texte noir
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          textStyle: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 12),
                          elevation: 0, // Enlève l'ombre par défaut
                        ),
                        child: const Text("OFF"),
                      ),
                      const SizedBox(width: 12),
                      // OutlinedButton pour Alarm Reset
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF3A82F7), // Texte bleu
                          side: const BorderSide(
                              color: Color(0xFF3A82F7),
                              width: 1.5), // Bordure bleue
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          textStyle: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                        child: const Text("Alarm Reset"),
                      )
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 🔹 Flow & Energy cards
            Row(
              children: [
                Expanded(
                  child: _dataCard(
                    icon: Icons.access_time,
                    iconColor: Colors.blue,
                    dataRows: [
                      _DataRowContent(
                        value: "0 m³/h",
                        label: "Current Flow",
                        valueStyle: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      _DataRowContent(
                        value: "0 m³",
                        label: "Today's Flow",
                      ),
                      _DataRowContent(
                        value: "${system.totalFlow.toStringAsFixed(3)} m³",
                        label: "Total Flow",
                        valueColor: Colors.blue,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _dataCard(
                    icon: Icons.flash_on,
                    iconColor: Colors.orange,
                    dataRows: [
                      _DataRowContent(
                        value: "0 kWh",
                        label: "Today's PV Generation",
                        valueStyle: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      _DataRowContent(
                        value: "${system.totalEnergy.toStringAsFixed(2)} kWh",
                        label: "Total Energy",
                      ),
                      _DataRowContent(
                        value: "USD 233.199",
                        label: "Total Revenue",
                        valueColor: Colors.orange,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // 🔹 Bottom menu
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              children: [
                _MenuItem(
                  icon: Icons.pie_chart,
                  label: "Statistics",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const StatisticsPage()),
                  ),
                ),
                _MenuItem(
                  icon: Icons.warning,
                  label: "Alarm Record",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AlarmRecordingPage(system: system)),
                  ),
                ),
                _MenuItem(
                  icon: Icons.analytics,
                  label: "Operation Data",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => OperationDataPage(system: system)),
                  ),
                ),
                _MenuItem(
                  icon: Icons.tune,
                  label: "Parameter debugging",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ParameterDebuggingPage()),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value,
      {TextStyle? valueStyle, Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 15, color: Color.fromARGB(255, 0, 0, 0))),
        Text(value,
            style: valueStyle ??
                TextStyle(
                    fontWeight: FontWeight.bold,
                    color: valueColor ?? Colors.black)),
      ],
    );
  }

  Widget _dataCard({
    required IconData icon,
    required Color iconColor,
    required List<_DataRowContent> dataRows,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(height: 8),
          ...dataRows.map((row) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(row.value,
                        style: row.valueStyle ??
                            TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: row.valueColor ?? Colors.black)),
                    Text(row.label,
                        style: const TextStyle(
                            fontSize: 13,
                            color: Color.fromARGB(255, 79, 79, 79))),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case "Normal":
        return Colors.green;
      case "Alarm":
        return Colors.red;
      case "Standby":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}

class _DataRowContent {
  final String value;
  final String label;
  final TextStyle? valueStyle;
  final Color? valueColor;

  _DataRowContent({
    required this.value,
    required this.label,
    this.valueStyle,
    this.valueColor,
  });
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.all(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.blue),
            const SizedBox(height: 8),
            Text(label,
                style: const TextStyle(color: Colors.black54, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}