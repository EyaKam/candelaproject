import 'package:flutter/material.dart';
import 'widreutilisable.dart'; // Vérifie bien le nom de ton fichier ici
import '/infopages/currentpowerpage.dart';
import '/infopages/totalflowpage.dart';

class StatsGrid extends StatelessWidget {
  const StatsGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.3,
      children: [
        buildStatusCard(
          'Current Power',
          '5.2',
          'kW',
          Icons.flash_on,
          const Color.fromARGB(255, 255, 157, 9),
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CurrentPowerPage(),
              ),
            );
            },
          ),
        buildStatusCard(
          'Today\'s Energy',
          '387',
          'kWh',
          Icons.battery_charging_full,
          Colors.green,
        ),
        buildStatusCard(
          'Efficiency',
          '94.2',
          '%',
          Icons.check_circle,
          Colors.purple,
        ),
        buildStatusCard(
          'Total Flow',
          '1200',
          'm³',
          Icons.water_drop,
          Colors.blue,
         
          () {
            Navigator.push(
             context,
              MaterialPageRoute(builder: (context) => TotalFlowPage()),
            );
           },
        ),
      ],
    );
  }
}
