// Ajout de l'import pour System
import 'package:flutter/material.dart';
import '/models/system.dart'; 
// Modèle pour une alarme
class AlarmRecord {
  final String code;
  final String description;
  final String countdownType;
  final String faultType;
  final DateTime timestamp;

  AlarmRecord({
    required this.code,
    required this.description,
    required this.countdownType,
    required this.faultType,
    required this.timestamp,
  });
}

class AlarmRecordingPage extends StatefulWidget {
  final System system; // Ajout du paramètre system
  
  const AlarmRecordingPage({super.key, required this.system});

  @override
  State<AlarmRecordingPage> createState() => _AlarmRecordingPageState();
}

class _AlarmRecordingPageState extends State<AlarmRecordingPage> {
  List<AlarmRecord> alarms = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchAlarms();
  }

  // Méthode pour simuler la récupération des données d'alarmes basée sur le système
  Future<void> fetchAlarms() async {
    setState(() {
      isLoading = true;
    });
    
    await Future.delayed(const Duration(milliseconds: 1000));
    
    // Simuler différents résultats selon le système sélectionné
    List<AlarmRecord> fetchedAlarms = [];
    
    // Logique basée sur le nom du système et son statut
    if (widget.system.status == "Alarm" || widget.system.status == "Offline") {
      if (widget.system.name == "Bilelfrikha") {
        fetchedAlarms = [
          AlarmRecord(
            code: "E32.00",
            description: "System Critical Error(Err32)",
            countdownType: "Countdown No.1 fault type",
            faultType: "Err32",
            timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          ),
          AlarmRecord(
            code: "E15.00",
            description: "Temperature Fault(Err15)",
            countdownType: "Countdown No.2 fault type",
            faultType: "Err15",
            timestamp: DateTime.now().subtract(const Duration(hours: 5)),
          ),
          AlarmRecord(
            code: "E09.00",
            description: "Undervoltage Fault(Err09)",
            countdownType: "Countdown No.3 fault type",
            faultType: "Err09",
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
          ),
        ];
      } else if (widget.system.name == "Testbureau") {
        fetchedAlarms = [
          AlarmRecord(
            code: "E00.00",
            description: "System Offline(Err00)",
            countdownType: "Countdown No.1 fault type",
            faultType: "Err00",
            timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
          ),
          AlarmRecord(
            code: "E10.00",
            description: "Communication Lost(Err10)",
            countdownType: "Countdown No.2 fault type",
            faultType: "Err10",
            timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          ),
        ];
      }
    } else if (widget.system.status == "Standby") {
      fetchedAlarms = [
        AlarmRecord(
          code: "W01.00",
          description: "System on Standby(Warning)",
          countdownType: "Countdown No.1 warning type",
          faultType: "Warn01",
          timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        ),
      ];
    }
    // Si le statut est "Normal", pas d'alarmes (liste vide)
    
    setState(() {
      alarms = fetchedAlarms;
      isLoading = false;
    });
  }

  // Méthode pour construire une carte d'alarme
  Widget _buildAlarmCard(AlarmRecord alarm) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Colors.red.shade50,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    alarm.code,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      _showAlarmDetails(alarm);
                    },
                    icon: Icon(
                      Icons.visibility,
                      color: Colors.blue.shade600,
                      size: 18,
                    ),
                    label: Text(
                      "View Details",
                      style: TextStyle(
                        color: Colors.blue.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                "(${alarm.countdownType})",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.red.shade200,
                    width: 1,
                  ),
                ),
                child: Text(
                  alarm.description,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.red.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Time: ${_formatDateTime(alarm.timestamp)}",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Méthode pour formater la date et l'heure
  String _formatDateTime(DateTime dateTime) {
    return "${dateTime.day.toString().padLeft(2, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
  }

  // Méthode pour afficher les détails de l'alarme
  void _showAlarmDetails(AlarmRecord alarm) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Alarm Details - ${alarm.code}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow("Code:", alarm.code),
              _buildDetailRow("Type:", alarm.countdownType),
              _buildDetailRow("Fault:", alarm.faultType),
              _buildDetailRow("Time:", _formatDateTime(alarm.timestamp)),
              _buildDetailRow("Description:", alarm.description),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Close",
                style: TextStyle(
                  color: Colors.blue.shade600,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Define a consistent theme for the app
    final Color primaryColor = Colors.blue.shade700;
    final Color backgroundColor = Colors.grey.shade200;
    final Color cardColor = const Color.fromARGB(255, 255, 252, 255);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Alarm Record',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        foregroundColor: Colors.black,
        backgroundColor: cardColor,
        elevation: 2, // Add a subtle shadow
        actions: [
          TextButton(
              onPressed: () {
                //ajouter 
              },
            child: Text(
              'Error Record',
              style: TextStyle(
                color: primaryColor, // Use accent color for text button
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // En-tête avec informations du système
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  primaryColor.withOpacity(0.8),
                  primaryColor,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        widget.system.status == "Normal"
                            ? Icons.check_circle
                            : widget.system.status == "Alarm"
                                ? Icons.warning
                                : widget.system.status == "Standby"
                                    ? Icons.pause_circle
                                    : Icons.error,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.system.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Type: ${widget.system.type}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Status: ${widget.system.status}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text("Loading alarm data..."),
                      ],
                    ),
                  )
                : alarms.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.archive_outlined, // A more relevant and modern icon
                              size: 80,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No data available', // Improved text
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try another device or check later.', // A helpful subtitle
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade400,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(top: 8),
                        itemCount: alarms.length,
                        itemBuilder: (context, index) {
                          return _buildAlarmCard(alarms[index]);
                        },
                      ),
          ),
        ],
      ),
    );
  }
}