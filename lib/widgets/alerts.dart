import 'package:flutter/material.dart';
import '/infopages/urgentrepairpage.dart';

class AlertPanel extends StatelessWidget {
  const AlertPanel({super.key});

  Widget _buildAlertItem(
      IconData icon,
      String title,
      String time,
      Color color, {
        VoidCallback? onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // Remplacement de margin par padding pour un espacement interne
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.symmetric(vertical: 4), // Réduction de la marge verticale entre les éléments
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12), // Rayon de bordure plus petit
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05), // Ombre plus subtile
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8), // Réduction du padding interne pour l'icône
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8), // Remplacement de la forme de cercle par des bords arrondis
              ),
              child: Icon(icon, color: color, size: 20), // Taille d'icône inchangée
            ),
            const SizedBox(width: 12), // Espacement plus petit
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13, // Taille de la police plus petite
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 11, // Taille de la police plus petite
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.arrow_forward_ios, color: Colors.grey.withOpacity(0.7), size: 12), // Icône plus petite et grise
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16), // Padding global réduit
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16), // Rayon de bordure plus petit pour le conteneur principal
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.warning_amber_rounded, color: Colors.deepOrange, size: 20), // Taille d'icône plus petite
              SizedBox(width: 8),
              Text(
                'Recent Alerts',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold), // Taille de la police plus petite
              ),
            ],
          ),
          const SizedBox(height: 12), // Espacement réduit
          _buildAlertItem(
            Icons.person,
            'Urgent client system repair required.',
            'Action needed.',
            Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UrgentRepairPage()
                ), // Remplacement de ClientListPage
              );
            },
          ),
            _buildAlertItem(
            Icons.check_circle,
            'Daily Production Target Exceeded',
            '1 day ago',
            Colors.green,
          ),
        ],
      ),
    );
  }
}