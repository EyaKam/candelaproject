// home.dart
import 'package:flutter/material.dart';
import 'widgets/stats.dart';
import 'widgets/status.dart';
import 'widgets/energy.dart';
import 'widgets/earnings.dart';
import 'widgets/alerts.dart';
import 'widgets/meteo.dart';

class home extends StatelessWidget { // C'est maintenant un StatelessWidget
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            Icon(Icons.wb_sunny, color: const Color.fromARGB(255, 255, 230, 0), size: 32),
            SizedBox(width: 12),
            Text(
              'Solar Pump Monitor',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  'Online',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            meteo(condition: 'Ensoleillement élevé', temperature: 33.0),
            SizedBox(height: 1),
            StatsGrid(),
            SizedBox(height: 24),
            SystemStatusCard(),
            SizedBox(height: 16),
            EnergyProductionCard(),
            SizedBox(height: 16),
            RevenueCard(),
            SizedBox(height: 16),
            AlertPanel(),    
            SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}