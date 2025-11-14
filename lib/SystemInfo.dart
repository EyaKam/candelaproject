import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '/infopages/systeminfo/createsystempage.dart';
import '/infopages/systeminfo/detailspage.dart';
import 'models/system.dart'; 

class SystemInfoPage extends StatefulWidget {
  const SystemInfoPage({super.key});

  @override
  State<SystemInfoPage> createState() => _SystemInfoPageState();
}

class _SystemInfoPageState extends State<SystemInfoPage> {
  List<System> systems = []; // Liste vide au démarrage
  bool isLoading = true; // Indicateur de chargement
  String sortBy = "Date";
  bool descending = true;
  String? filterStatus;

  // AJOUT IMPORTANT : Appeler fetchSystems() au démarrage
  @override
  void initState() {
    super.initState();
    fetchSystems(); // C'est ça qui manquait !
  }

  // Méthode pour simuler la récupération de données depuis une API
  Future<void> fetchSystems() async {
    await Future.delayed(const Duration(milliseconds: 500));
    List<System> fetchedSystems = [
      System(
        name: "Testbureau",
        type: "PDS33",
        status: "Offline",
        totalFlow: 0.0,
        totalEnergy: 0.0,
        createdAt: DateTime(2025, 7, 16, 19, 38, 22),
        // Données spécifiques pour Testbureau
        operationFrequency: '0.00 Hz',
        outputCurrent: '0.00 A',
        operationTime: '55 h',
        busVoltage: '0.00 V',
        outputVoltage: '0.00 V',
        errorCode: '0',
        realTimePower: '0.0 kW',
      ),
      System(
        name: "mezghanni",
        type: "PDS33",
        status: "Normal",
        totalFlow: 440.49,
        totalEnergy: 777.33,
        createdAt: DateTime(2024, 7, 22, 17, 15, 56),
        // Données spécifiques pour mezghanni
        operationFrequency: '250.0 Hz',
        outputCurrent: '2.5 A',
        operationTime: '1882 h',
        busVoltage: '350.0 V',
        outputVoltage: '320.0 V',
        errorCode: '0',
        realTimePower: '2.5 kW',
      ),
      System(
        name: "Bilelfrikha",
        type: "PDS33",
        status: "Alarm",
        totalFlow: 5559.57,
        totalEnergy: 19622.0,
        createdAt: DateTime(2024, 6, 27, 21, 52, 14),
        // Données spécifiques pour Bilelfrikha
        operationFrequency: '0.00 Hz',
        outputCurrent: '0.00 A',
        operationTime: '3410 h',
        busVoltage: '0.00 V',
        outputVoltage: '0.00 V',
        errorCode: '32',
        realTimePower: '0.0 kW',
      ),
    ];
    setState(() {
      systems = fetchedSystems;
      isLoading = false; // Important : mettre à false après le chargement
    });
  }

  @override
  Widget build(BuildContext context) {
    List<System> filteredSystems = systems;

    // Filtrer par status
    if (filterStatus != null) {
      filteredSystems =
          filteredSystems.where((s) => s.status == filterStatus).toList();
    }

    // Trier selon critère
    if (sortBy == "Date") {
      filteredSystems.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    } else if (sortBy == "Flow") {
      filteredSystems.sort((a, b) => a.totalFlow.compareTo(b.totalFlow));
    }

    if (descending) {
      filteredSystems = filteredSystems.reversed.toList();
    }

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text(
          "System Info",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.black),
        ),
        backgroundColor: const Color.fromARGB(255, 252, 250, 250),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () async {
                final newSystem = await Navigator.push<System>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreateSystemPage(),
                  ),
                );
                if (newSystem != null) {
                  setState(() {
                    systems.add(newSystem);
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 201, 201, 201), // fond gris clair comme la carte
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.add, color: Colors.black),
              ),
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list, color: Colors.black),
            onSelected: (value) {
              setState(() {
                if (value == "Date ↑") {
                  sortBy = "Date";
                  descending = false;
                } else if (value == "Date ↓") {
                  sortBy = "Date";
                  descending = true;
                } else if (value == "Flow ↑") {
                  sortBy = "Flow";
                  descending = false;
                } else if (value == "Flow ↓") {
                  sortBy = "Flow";
                  descending = true;
                } else {
                  filterStatus = value == "All" ? null : value;
                }
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: "Date ↑", child: Text("Date (Asc)")),
              const PopupMenuItem(value: "Date ↓", child: Text("Date (Desc)")),
              const PopupMenuItem(
                  value: "Flow ↑", child: Text("Flow (Low→High)")),
              const PopupMenuItem(
                  value: "Flow ↓", child: Text("Flow (High→Low)")),
              const PopupMenuDivider(),
              const PopupMenuItem(value: "All", child: Text("Tous les états")),
              const PopupMenuItem(value: "Normal", child: Text("Normal")),
              const PopupMenuItem(value: "Alarm", child: Text("Alarm")),
              const PopupMenuItem(value: "Standby", child: Text("Standby")),
              const PopupMenuItem(value: "Offline", child: Text("Offline")),
            ],
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: filteredSystems.length,
              itemBuilder: (context, index) {
                final system = filteredSystems[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SystemDetailsPage(system: system),
                        ),
                      );
                    },
                    leading: Icon(
                      Icons.circle,
                      color: system.status == "Normal"
                          ? Colors.green
                          : system.status == "Alarm"
                              ? Colors.red
                              : system.status == "Standby"
                                  ? Colors.orange
                                  : Colors.grey,
                      size: 16,
                    ),
                    title: Text(
                      system.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Type: ${system.type}"),
                        Text(
                            "💧 Total Flow: ${system.totalFlow.toStringAsFixed(2)} m³"),
                        Text(
                            "⚡ Total Energy: ${system.totalEnergy.toStringAsFixed(2)} kWh"),
                        Text(
                            "📅 Created: ${DateFormat('dd-MM-yyyy HH:mm:ss').format(system.createdAt)}"),
                      ],
                    ),
                    trailing: Text(
                      system.status,
                      style: TextStyle(
                        color: system.status == "Normal"
                            ? Colors.green
                            : system.status == "Alarm"
                                ? Colors.red
                                : system.status == "Standby"
                                    ? Colors.orange
                                    : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}