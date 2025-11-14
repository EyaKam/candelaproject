// details.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DataDetailsPage extends StatefulWidget {
  // Mettez à jour les paramètres pour accepter la liste de données et l'état de chargement
  final String title;
  final String unit;
  final IconData icon;
  final Color iconColor;
  final bool isLoading;
  final List<FlSpot> globalData;
  final List<FlSpot> userData;
  final void Function(String user, String period) onViewChanged;

  const DataDetailsPage({
    required this.title,
    required this.unit,
    required this.icon,
    required this.iconColor,
    required this.isLoading,
    required this.globalData,
    required this.userData,
    required this.onViewChanged,
    super.key,
  });

  @override
  State<DataDetailsPage> createState() => _DataDetailsPageState();
}

class _DataDetailsPageState extends State<DataDetailsPage> {
  String selectedView = 'global';
  String selectedPeriod = 'Jour';

  List<String> users = ['u1', 'u2', 'u3'];
  List<String> periods = ['Jour', 'Semaine', 'Mois'];
  
  List<FlSpot> get currentSpots => selectedView == 'global' ? widget.globalData : widget.userData;

  @override
  void initState() {
    super.initState();
    // Appeler la fonction de rappel initiale pour charger les données
    // Ceci s'exécute une fois lorsque le widget est créé
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onViewChanged(selectedView, selectedPeriod);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontSize: 18),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 8, 8, 8)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card avec la valeur principale
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        widget.icon,
                        color: widget.iconColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _getCardTitle(),
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Affiche la valeur actuelle ou un indicateur de chargement
                  Text(
                    widget.isLoading ? '...' : _getCurrentValue(),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: widget.iconColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Section "Afficher par"
            Text(
              'Afficher par :',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),

            // Dropdown Vue globale/utilisateur
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedView,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[800],
                  ),
                  items: [
                    const DropdownMenuItem(
                      value: 'global',
                      child: Text('Vue globale'),
                    ),
                    ...users.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text('Utilisateur $e'),
                    )),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedView = value!;
                    });
                    widget.onViewChanged(value!, selectedPeriod); // Appeler la fonction de rappel
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Section "Période"
            Text(
              'Période :',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),

            // Dropdown Période
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedPeriod,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[800],
                  ),
                  items: periods
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPeriod = value!;
                    });
                    widget.onViewChanged(selectedView, value!); // Appeler la fonction de rappel
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Graphique
            Expanded(
              child: widget.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Label axe Y (vertical)
                          RotatedBox(
                            quarterTurns: 3,
                            child: Text(
                              _getYAxisLabel(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Graphique
                          Expanded(
                            child: Column(
                              children: [
                                Expanded(
                                  child: LineChart(
                                    LineChartData(
                                      minX: 0,
                                      maxX: currentSpots.length.toDouble() - 1,
                                      minY: 0,
                                      maxY: _getMaxY(currentSpots),
                                      gridData: FlGridData(
                                        show: true,
                                        drawVerticalLine: true,
                                        drawHorizontalLine: true,
                                        horizontalInterval: _getHorizontalInterval(currentSpots),
                                        verticalInterval: 1,
                                        getDrawingHorizontalLine: (value) {
                                          return FlLine(
                                            color: Colors.grey[300]!,
                                            strokeWidth: 1,
                                          );
                                        },
                                        getDrawingVerticalLine: (value) {
                                          return FlLine(
                                            color: Colors.grey[300]!,
                                            strokeWidth: 1,
                                          );
                                        },
                                      ),
                                      borderData: FlBorderData(
                                        show: true,
                                        border: Border.all(color: Colors.grey[300]!, width: 1),
                                      ),
                                      lineBarsData: [
                                        LineChartBarData(
                                          spots: currentSpots,
                                          isCurved: true,
                                          color: widget.iconColor,
                                          barWidth: 3,
                                          dotData: FlDotData(
                                            show: true,
                                            getDotPainter: (spot, percent, barData, index) =>
                                                FlDotCirclePainter(
                                              radius: 4,
                                              color: widget.iconColor,
                                              strokeWidth: 2,
                                              strokeColor: Colors.white,
                                            ),
                                          ),
                                          belowBarData: BarAreaData(
                                            show: true,
                                            color: widget.iconColor.withOpacity(0.3),
                                          ),
                                        ),
                                      ],
                                      titlesData: FlTitlesData(
                                        leftTitles: AxisTitles(
                                          sideTitles: SideTitles(
                                            showTitles: true,
                                            reservedSize: 40,
                                            interval: _getHorizontalInterval(currentSpots),
                                            getTitlesWidget: (value, meta) {
                                              return Text(
                                                value.toInt().toString(),
                                                style: TextStyle(
                                                  color: Colors.grey[600],
                                                  fontSize: 12,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        bottomTitles: AxisTitles(
                                          sideTitles: SideTitles(
                                            showTitles: true,
                                            reservedSize: 30,
                                            getTitlesWidget: (value, meta) {
                                              return Text(
                                                _getBottomTitle(value.toInt()),
                                                style: TextStyle(
                                                  color: Colors.grey[600],
                                                  fontSize: 12,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        topTitles: const AxisTitles(
                                          sideTitles: SideTitles(showTitles: false),
                                        ),
                                        rightTitles: const AxisTitles(
                                          sideTitles: SideTitles(showTitles: false),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCardTitle() {
    if (widget.title.contains('Puissance')) {
      return 'la Puissance Actuelle';
    } else if (widget.title.contains('Débit')) {
      return 'le Débit Total';
    }
    return widget.title;
  }

  // Cette méthode a été modifiée pour utiliser les données réelles
  String _getCurrentValue() {
    if (currentSpots.isNotEmpty) {
      // Retourne la dernière valeur de la liste de points
      return '${currentSpots.last.y.toStringAsFixed(1)} ${widget.unit}';
    }
    return '0.0 ${widget.unit}';
  }

  String _getYAxisLabel() {
    if (widget.title.contains('Puissance')) {
      return 'Puissance (${widget.unit}/h)';
    } else if (widget.title.contains('Débit')) {
      return 'Débit (${widget.unit}/h)';
    }
    return 'Valeur (${widget.unit})';
  }

  String _getBottomTitle(int index) {
    if (selectedPeriod == 'Semaine') {
      const days = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
      return index < days.length ? days[index] : '';
    } else if (selectedPeriod == 'Jour') {
      const hours = ['0h', '6h', '12h', '18h', '24h'];
      return index < hours.length ? hours[index] : '';
    } else {
      return '${index + 1}';
    }
  }

  double _getMaxY(List<FlSpot> spots) {
    if (spots.isEmpty) return 10;
    
    double max = 0;
    for (var spot in spots) {
      if (spot.y > max) max = spot.y;
    }
    
    // Ajouter une marge de 10-20% et arrondir vers le haut
    double maxWithMargin = max * 1.15; // Ajoute 15% de marge
    
    if (maxWithMargin <= 20) {
      return ((maxWithMargin / 5).ceil() * 5).toDouble(); // Arrondir au multiple de 5
    } else if (maxWithMargin <= 100) {
      return ((maxWithMargin / 10).ceil() * 10).toDouble(); // Arrondir au multiple de 10
    } else if (maxWithMargin <= 1000) {
      return ((maxWithMargin / 50).ceil() * 50).toDouble(); // Arrondir au multiple de 50
    } else {
      return ((maxWithMargin / 200).ceil() * 200).toDouble(); // Arrondir au multiple de 200
    }
  }

  double _getHorizontalInterval(List<FlSpot> spots) {
    double maxY = _getMaxY(spots);
    
    if (maxY <= 20) {
      return 5;
    } else if (maxY <= 100) {
      return 10;
    } else if (maxY <= 1000) {
      return 50;
    } else {
      return 200;
    }
  }
}