import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; 
import 'home.dart';
import 'User.dart';
import 'SystemInfo.dart';
import 'navbottom.dart';
import 'loginpage.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Déclare les variables d'état pour le statut de connexion et le chargement
  bool _isLoggedIn = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // Fonction asynchrone pour vérifier le statut de connexion
  void _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    // Récupère la valeur 'isLoggedIn'. Si elle est nulle, on utilise 'false'
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    setState(() {
      _isLoggedIn = isLoggedIn;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Si l'application est encore en train de vérifier le statut
    if (_isLoading) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            // Affiche un indicateur de chargement
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
      );
    }

    // Une fois la vérification terminée, navigue vers la bonne page
    return MaterialApp(
      title: 'Solar Pump Monitor',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(188, 2, 85, 96),
          foregroundColor: Colors.white,
        ),
      ),
      // Définit la page d'accueil en fonction du statut de connexion
      home: _isLoggedIn ? const MainScreen() : const LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  Widget _getCurrentPage() {
    switch (_selectedIndex) {
      case 0:
        // Correction : Utiliser le nom de la classe avec une majuscule
        return  home(); 
      case 1:
        return const SystemInfoPage();
      case 2:
        // Correction : Utiliser le nom de la classe avec une majuscule
        return  User();
      default:
        return  home();
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getCurrentPage(),
      bottomNavigationBar: MainNavigationScreen(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}