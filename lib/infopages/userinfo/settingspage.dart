// pages/settings.dart
import 'package:flutter/material.dart';
import '/widgets/widreutilisable.dart';
import '/infopages/userinfo/acc&secpage.dart';
import '/infopages/userinfo/notifpage.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Settings'),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 252, 250, 250),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        children: [
          // Section "Account and Security"
          buildSettingCard(
            title: 'Account and Security',
            icon: Icons.person,
            iconColor: Colors.green,
            trailingWidget: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AccountAndSecurityPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 8),

          // Section "Alarm notification"
          buildSettingCard(
            title: 'notification',
            icon: Icons.notifications,
            iconColor: Colors.orange,
            trailingWidget: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AlarmNotificationPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 8),

          // Section "À propos"
          buildSettingCard(
            title: 'À propos',
            icon: Icons.info_outline,
            iconColor: Colors.purple,
            trailingWidget: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('À propos'),
                    content: const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Solar Pump Monitor'),
                        SizedBox(height: 8),
                        Text('Version: 1.0.0'),
                        SizedBox(height: 8),
                        Text('Application de monitoring à distance d\'onduleurs de pompage solaires'),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('OK'),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
