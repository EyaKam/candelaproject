// total_flow_page.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'details.dart'; // Assurez-vous d'importer le fichier modifié

class TotalFlowPage extends StatefulWidget {
  const TotalFlowPage({super.key});

  @override
  State<TotalFlowPage> createState() => _TotalFlowPageState();
}

class _TotalFlowPageState extends State<TotalFlowPage> {
  // Déclarer les variables d'état pour la gestion des données
  bool isLoading = true;
  List<FlSpot> _globalData = [];
  List<FlSpot> _userData = [];
  String selectedView = 'global';
  String selectedPeriod = 'Jour';

  @override
  void initState() {
    super.initState();
    // Charger les données initiales lorsque le widget est créé
    _fetchFlowData(selectedView, selectedPeriod);
  }

  // Fonction pour simuler la récupération des données de l'API
  Future<void> _fetchFlowData(String user, String period) async {
    setState(() {
      isLoading = true; // Active l'état de chargement
    });
    
    // Simuler un appel API. Remplacez cette partie par votre propre logique d'appel HTTP.
    
    
    // Données de remplacement basées sur l'utilisateur et la période
    List<FlSpot> fetchedData;
    if (period == 'Jour') {
      if (user == 'global') {
        fetchedData = [FlSpot(0, 12), FlSpot(1, 15), FlSpot(2, 14), FlSpot(3, 17), FlSpot(4, 18)];
      } else {
        fetchedData = [FlSpot(0, 3), FlSpot(1, 3.5), FlSpot(2, 3.8), FlSpot(3, 4), FlSpot(4, 4.2)];
      }
    } else if (period == 'Semaine') {
      if (user == 'global') {
        fetchedData = [FlSpot(0, 8), FlSpot(1, 12), FlSpot(2, 9), FlSpot(3, 16), FlSpot(4, 18), FlSpot(5, 14), FlSpot(6, 10)];
      } else {
        fetchedData = List.generate(7, (i) => FlSpot(i.toDouble(), 10 + i * 1.5));
      }
    } else { // Mois
      fetchedData = List.generate(30, (i) => FlSpot(i.toDouble(), 12 + (i % 6) * 2.0));
    }

    setState(() {
      if (user == 'global') {
        _globalData = fetchedData;
      } else {
        _userData = fetchedData;
      }
      isLoading = false; // Désactive l'état de chargement
    });
  }

  @override
  Widget build(BuildContext context) {
    return DataDetailsPage(
      title: 'Détails du Débit Total',
      unit: 'm³',
      icon: Icons.water_drop_rounded,
      iconColor: Colors.blue,
      isLoading: isLoading,
      globalData: _globalData,
      userData: _userData,
      onViewChanged: (user, period) {
        // Mettre à jour l'état et charger les nouvelles données
        setState(() {
          selectedView = user;
          selectedPeriod = period;
        });
        _fetchFlowData(user, period);
      },
    );
  }
}