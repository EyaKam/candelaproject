// widgets/energy.dart
import 'package:flutter/material.dart';

class EnergyProductionCard extends StatelessWidget {
  Widget _buildEnergyRow(String period, String value, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            period,
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.flash_on, color: Colors.blue, size: 20),
              SizedBox(width: 8),
              Text(
                'Energy Production',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          _buildEnergyRow('Today', '387 kWh', Colors.blue),
          _buildEnergyRow('This Week', '2,541 kWh', Colors.blue),
          _buildEnergyRow('This Month', '18,299 kWh', Colors.blue),
          _buildEnergyRow('Total Generated', '156,847 kWh', Colors.green),
        ],
      ),
    );
  }
}