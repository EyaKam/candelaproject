import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerServiceContactPage extends StatelessWidget {
  const CustomerServiceContactPage({Key? key}) : super(key: key);

  // Remplacez ces valeurs par vos informations réelles
  final String _phoneNumber = '+33 1 23 45 67 89';
  final String _emailAddress = 'support@votreapp.com';

  // Fonction pour lancer un appel téléphonique
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      // Gérer le cas où l'appel ne peut pas être lancé
      debugPrint('Impossible de lancer l\'appel vers $phoneNumber');
    }
  }

  // Fonction pour ouvrir le client de messagerie
  Future<void> _sendEmail(String emailAddress) async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: emailAddress,
      query: 'subject=Demande de support&body=Bonjour,\n\n',
    );
    
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      debugPrint('Impossible d\'ouvrir le client de messagerie');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text(
          'Customer Service Contact',
        ),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 252, 250, 250),
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section du numéro de téléphone
            const Text(
              'Par téléphone',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text('Numéro de téléphone'),
              subtitle: Text(_phoneNumber),
              onTap: () => _makePhoneCall(_phoneNumber),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Disponible du lundi au vendredi, de 9h00 à 18h00.',
                style: TextStyle(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 24),
            
            // Section de l'adresse e-mail
            const Text(
              'Par e-mail',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.email, color: Colors.blue),
              title: const Text('Adresse e-mail'),
              subtitle: Text(_emailAddress),
              onTap: () => _sendEmail(_emailAddress),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Nous vous répondrons dans les 24h.',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}