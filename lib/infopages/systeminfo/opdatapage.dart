import 'package:flutter/material.dart';
import '/models/system.dart'; // Assurez-vous d'importer la classe System

class OperationDataPage extends StatelessWidget {
  final System system; // Déclarez un champ pour le système
  
  const OperationDataPage({super.key, required this.system}); // Ajoutez-le au constructeur

  @override
  Widget build(BuildContext context) {
    Color getStatusColor(String status) {
      switch (status) {
        case 'Normal':
          return Colors.green;
        case 'Standby':
          return Colors.orange.shade800;
        case 'Alarm':
          return Colors.red;
        case 'Offline':
          return Colors.grey;
        default:
          return Colors.black;
      }
    }

    // Fonction pour construire une seule carte pour un paramètre (SANS bouton Save)
    Widget _buildParameterCard({
      required String title,
      required String value,
      String? secondaryValue,
      Color? valueColor,
    }) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          shadowColor: Colors.black26,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  Colors.grey.shade50,
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: (valueColor ?? Colors.blue).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: (valueColor ?? Colors.blue).withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          value,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: valueColor ?? Colors.blue.shade700,
                          ),
                        ),
                        if (secondaryValue != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            secondaryValue,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Operation Data",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // En-tête amélioré
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.blue.shade600,
                    Colors.blue.shade800,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.shade200,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    system.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      '1#',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Les cartes affichent maintenant les données de l'objet 'system'
            _buildParameterCard(
              title: 'Working Status',
              value: system.status,
              valueColor: getStatusColor(system.status),
            ),
            _buildParameterCard(
              title: 'Operation frequency',
              value: system.operationFrequency,
            ),
            _buildParameterCard(
              title: 'Output current',
              value: system.outputCurrent,
            ),
            _buildParameterCard(
              title: 'Operation time',
              value: system.operationTime,
            ),
            _buildParameterCard(
              title: 'Bus voltage',
              value: system.busVoltage,
            ),
            _buildParameterCard(
              title: 'Output voltage',
              value: system.outputVoltage,
            ),
            _buildParameterCard(
              title: 'Error code',
              value: system.errorCode,
              valueColor: system.errorCode != '0' ? Colors.red : Colors.green,
            ),
            _buildParameterCard(
              title: 'Real-time Power',
              value: system.realTimePower,
            ),
            _buildParameterCard(
              title: 'Flow',
              value: '${system.totalFlow.toStringAsFixed(2)} m³',
            ),
            _buildParameterCard(
              title: 'Power generation',
              value: '${system.totalEnergy.toStringAsFixed(2)} kWh',
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}