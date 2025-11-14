// current_power_page.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'details.dart';

class CurrentPowerPage extends StatefulWidget {
  const CurrentPowerPage({super.key});

  @override
  State<CurrentPowerPage> createState() => _CurrentPowerPageState();
}

class _CurrentPowerPageState extends State<CurrentPowerPage> {
  // 1. Manage state for loading and data
  bool isLoading = true;
  List<FlSpot> globalData = [];
  List<FlSpot> userData = [];
  
  // 2. Define the data fetching function
  Future<void> fetchPowerData(String user, String period) async {
    setState(() {
      isLoading = true; // Show loading indicator
    });
    
    // Simuler un appel API. Remplacez cette partie par votre propre logique d'appel HTTP.
    
    
    // Exemple de données simulées.
    List<FlSpot> fetchedData = [
      FlSpot(0, 3.5),
      FlSpot(1, 4),
      FlSpot(2, 4.5),
      FlSpot(3, 5),
      FlSpot(4, 5.2),
    ];
    
    setState(() {
      if (user == 'global') {
        globalData = fetchedData;
      } else {
        userData = fetchedData;
      }
      isLoading = false; // Hide loading indicator
    });
  }

  @override
  void initState() {
    super.initState();
    // 3. Fetch initial data when the widget is created
    fetchPowerData('global', 'Jour'); 
  }
  
  @override
  Widget build(BuildContext context) {
    // 4. Pass the data directly to DataDetailsPage
    return DataDetailsPage(
      title: 'Détails de la Puissance Actuelle',
      unit: 'kW',
      icon: Icons.flash_on_rounded,
      iconColor: const Color.fromARGB(255, 242, 148, 8),
      isLoading: isLoading, // Pass the loading state
      globalData: globalData, // Pass the actual data
      userData: userData,
      onViewChanged: (user, period) { // Callback to fetch new data
        fetchPowerData(user, period);
      },
    );
  }
}