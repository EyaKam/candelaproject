import 'package:flutter/material.dart';
import '/widgets/widreutilisable.dart';
import '/infopages/userinfo/authoaccpage.dart';
import '/infopages/userinfo/remotepage.dart';
import '/infopages/userinfo/settingspage.dart';
import '/infopages/userinfo/messagepage.dart';
import '/infopages/userinfo/servicepage.dart';
import '/infopages/userinfo/profileeditpage.dart';
import 'package:shared_preferences/shared_preferences.dart'; 
import '../loginpage.dart'; 



class User extends StatefulWidget {
  const User({Key? key}) : super(key: key);

  @override
  _UserState createState() => _UserState();
}

class _UserState extends State<User> {
  // Variables d'état pour conserver les informations utilisateur
  String _userName = 'malekzouari'; // Utilisé pour le nom complet
  String _userEmail = 'malekzouari@candela.com.tn'; // Nouvelle variable pour l'e-mail
  String _userPhone = '+216 12 345 678'; // Nouvelle variable pour le téléphone
  Color _headerColor = const Color(0xFF1565C0);
  // Fonction de déconnexion (NOUVEAU)
  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn'); // Supprime l'état de connexion

    // Navigue vers la page de connexion et supprime toutes les routes précédentes
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }
  }

  // Fonction pour naviguer vers l'écran d'édition et recevoir les résultats
  void _navigateToEditProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfileEditPage(),
      ),
    );

    // Vérifie si le résultat n'est pas nul et met à jour l'état
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _userName = result['name'] as String;
        _userEmail = result['email'] as String;
        _userPhone = result['phone'] as String;
        _headerColor = result['color'] as Color;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderSection(context),
            const SizedBox(height: 25),
            _buildActionButtons(context),
            const SizedBox(height: 25),
            _buildMenuSection(context),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: _headerColor, // Utilise la couleur de l'état
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(25)),
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: Column(
              children: [
                const SizedBox(height: 35),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 45, color: _headerColor), // Utilise la couleur de l'état
                ),
                const SizedBox(height: 10),
                Text(
                  _userName, // Utilise la variable d'état pour le nom complet
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Profile Info'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              // Affiche l'e-mail mis à jour
                              Row(
                                children: <Widget>[
                                  Icon(Icons.email),
                                  SizedBox(width: 10),
                                  Text(_userEmail), // Utilise la variable d'état _userEmail
                                ],
                              ),
                              SizedBox(height: 10),
                              // Affiche le numéro de téléphone mis à jour
                              Row(
                                children: <Widget>[
                                  Icon(Icons.phone),
                                  SizedBox(width: 10),
                                  Text(_userPhone), // Utilise la variable d'état _userPhone
                                ],
                              ),
                            ],
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: Text("OK"),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Icon(Icons.contact_page, color: Colors.white70, size: 20),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 20,
          top: 35,
          child: IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: _navigateToEditProfile,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    // Reste inchangé
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 5)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildActionButton(Icons.gamepad_outlined, 'Remote', Colors.green, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => RemoteControlPage()));
            }),
            _buildActionButton(Icons.message_rounded, 'Message', Colors.indigo, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MessagePage()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color, VoidCallback onTap) {
    // Reste inchangé
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(color: color.withOpacity(0.3), blurRadius: 6, offset: const Offset(0, 3)),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          buildStatusCard('Authorized Access List', '', '', Icons.shield_outlined, Colors.blueGrey, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => AuthorizedAccessListPage()));
          }, true),
          const SizedBox(height: 8),
          buildStatusCard('Customer Service Contact', '', '', Icons.support_agent, Colors.teal, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CustomerServiceContactPage()));
          }, true),
          const SizedBox(height: 8),
          buildStatusCard('Settings', '', '', Icons.settings_outlined, Colors.deepPurple, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage()));
          }, true),
          const SizedBox(height: 8),
          buildStatusCard('Logout', '', '', Icons.logout, Colors.red, () {
           _logout();
          }, true),
        ],
      ),
    );
  }
}