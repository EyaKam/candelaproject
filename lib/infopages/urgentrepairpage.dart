import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrgentRepairPage extends StatefulWidget {
  const UrgentRepairPage({super.key});

  @override
  State<UrgentRepairPage> createState() => _UrgentRepairPageState();
}

class _UrgentRepairPageState extends State<UrgentRepairPage> {
  bool _isRefreshing = false;
  // Données mock des clients nécessitant une réparation
  List<RepairClient> urgentClients = [
    RepairClient(
      id: 'CLT001',
      name: 'Mohamed Ben Ali',
      address: 'Rue de la Liberté, Tunis',
      problemType: 'Quantité d\'eau insuffisante',
      urgencyLevel: UrgencyLevel.critical,
      reportedTime: DateTime.now().subtract(const Duration(hours: 2)),
      phoneNumber: '+216 98 123 456',
    ),
    RepairClient(
      id: 'CLT002',
      name: 'Fatma Trabelsi',
      address: 'Avenue Habib Bourguiba, Sfax',
      problemType: 'Pression faible',
      urgencyLevel: UrgencyLevel.high,
      reportedTime: DateTime.now().subtract(const Duration(hours: 4)),
      phoneNumber: '+216 97 654 321',
    ),
    RepairClient(
      id: 'CLT003',
      name: 'Ahmed Khelifi',
      address: 'Cité des Jardins, Sousse',
      problemType: 'Panne électrique pompe',
      urgencyLevel: UrgencyLevel.critical,
      reportedTime: DateTime.now().subtract(const Duration(hours: 1)),
      phoneNumber: '+216 99 888 777',
    ),
    RepairClient(
      id: 'CLT004',
      name: 'Leila Sassi',
      address: 'Zone industrielle, Monastir',
      problemType: 'vitesse de pompe instable',
      urgencyLevel: UrgencyLevel.medium,
      reportedTime: DateTime.now().subtract(const Duration(hours: 6)),
      phoneNumber: '+216 96 222 333',
    ),
    RepairClient(
      id: 'CLT005',
      name: 'Karim Mahfoudh',
      address: 'Rue des Oliviers, Bizerte',
      problemType: 'erreurs de paramétrage',
      urgencyLevel: UrgencyLevel.high,
      reportedTime: DateTime.now().subtract(const Duration(hours: 3)),
      phoneNumber: '+216 95 111 444',
    ),
  ];

  // Fonction pour rafraîchir les données
  Future<void> _refreshData() async {
    // Indiquer que le rafraîchissement commence
    setState(() {
      _isRefreshing = true;
    });
    
    // Simuler un délai de chargement (optionnel)
    await Future.delayed(const Duration(seconds: 1));
    
    // Actualiser la liste avec de nouvelles données ou réorganiser
    setState(() {
      _isRefreshing = false; // Arrêter l'indication de rafraîchissement
      
      // Ici vous pouvez :
      // 1. Recharger les données depuis une API
      // 2. Réorganiser la liste par urgence
      // 3. Mettre à jour les temps écoulés
      
      // Exemple : Mettre à jour les temps signalés pour simuler du temps réel
      for (int i = 0; i < urgentClients.length; i++) {
        // Les temps sont automatiquement recalculés dans _getTimeAgo()
        // car ils sont basés sur DateTime.now()
      }
      
      // Optionnel : Trier par niveau d'urgence puis par temps
      urgentClients.sort((a, b) {
        // D'abord par urgence (critique > urgent > moyen > faible)
        int urgencyComparison = _getUrgencyPriority(a.urgencyLevel) - _getUrgencyPriority(b.urgencyLevel);
        if (urgencyComparison != 0) return urgencyComparison;
        
        // Ensuite par temps (plus récent en premier)
        return b.reportedTime.compareTo(a.reportedTime);
      });
    });
  }

  // Fonction helper pour la priorité d'urgence
  int _getUrgencyPriority(UrgencyLevel level) {
    switch (level) {
      case UrgencyLevel.critical:
        return 1;
      case UrgencyLevel.high:
        return 2;
      case UrgencyLevel.medium:
        return 3;
      case UrgencyLevel.low:
        return 4;
    }
  }

  // Fonction pour lancer un appel téléphonique
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    
    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        // Afficher un message d'erreur si l'appel ne peut pas être lancé
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Impossible de lancer l\'appel vers $phoneNumber'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      // Gérer les erreurs
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors du lancement de l\'appel: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 242, 242),
      appBar: AppBar(
        title: Text(
          _isRefreshing ? 'Actualisation...' : 'Réparations Urgentes',
          style: TextStyle(
            color: const Color.fromARGB(255, 0, 0, 0), 
            fontSize: 20,
            fontWeight: _isRefreshing ? FontWeight.w400 : FontWeight.normal,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 0, 0, 0)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Color.fromARGB(255, 0, 0, 0)),
            onPressed: () {
              _refreshData();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Statistiques en haut
            Container(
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
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCard(
                    'Total',
                    urgentClients.length.toString(),
                    Colors.blue,
                    Icons.assignment,
                  ),
                  _buildStatCard(
                    'Critique',
                    urgentClients
                        .where((c) => c.urgencyLevel == UrgencyLevel.critical)
                        .length
                        .toString(),
                    Colors.red,
                    Icons.warning,
                  ),
                  _buildStatCard(
                    'Urgent',
                    urgentClients
                        .where((c) => c.urgencyLevel == UrgencyLevel.high)
                        .length
                        .toString(),
                    Colors.orange,
                    Icons.priority_high,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Titre de la liste
            Text(
              'Clients nécessitant une réparation',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 12),

            // Liste des clients
            Expanded(
              child: ListView.builder(
                itemCount: urgentClients.length,
                itemBuilder: (context, index) {
                  final client = urgentClients[index];
                  return _buildClientCard(client);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildClientCard(RepairClient client) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getUrgencyColor(client.urgencyLevel),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête avec nom et niveau d'urgence
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  client.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getUrgencyColor(client.urgencyLevel),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getUrgencyText(client.urgencyLevel),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // ID Client
          Text(
            'ID: ${client.id}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),

          // Adresse
          Row(
            children: [
              Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  client.address,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),

          // Problème
          Row(
            children: [
              Icon(Icons.build, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(
                client.problemType,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[800],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),

          // Temps écoulé
          Row(
            children: [
              Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(
                'Signalé il y a ${_getTimeAgo(client.reportedTime)}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Bouton d'appel circulaire avec InkWell
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: () => _makePhoneCall(client.phoneNumber),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.phone, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getUrgencyColor(UrgencyLevel level) {
    switch (level) {
      case UrgencyLevel.critical:
        return Colors.red;
      case UrgencyLevel.high:
        return Colors.orange;
      case UrgencyLevel.medium:
        return Colors.yellow[700]!;
      case UrgencyLevel.low:
        return Colors.green;
    }
  }

  String _getUrgencyText(UrgencyLevel level) {
    switch (level) {
      case UrgencyLevel.critical:
        return 'CRITIQUE';
      case UrgencyLevel.high:
        return 'URGENT';
      case UrgencyLevel.medium:
        return 'MOYEN';
      case UrgencyLevel.low:
        return 'FAIBLE';
    }
  }

  String _getTimeAgo(DateTime reportedTime) {
    final difference = DateTime.now().difference(reportedTime);
    if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else {
      return '${difference.inMinutes}min';
    }
  }

  // Ancienne fonction _makeCall remplacée par _makePhoneCall
  void makeCall(String phoneNumber) {
    // Cette fonction est maintenant obsolète, utilisez _makePhoneCall à la place
    _makePhoneCall(phoneNumber);
  }
}

class RepairClient {
  final String id;
  final String name;
  final String address;
  final String problemType;
  final UrgencyLevel urgencyLevel;
  final DateTime reportedTime;
  final String phoneNumber;

  RepairClient({
    required this.id,
    required this.name,
    required this.address,
    required this.problemType,
    required this.urgencyLevel,
    required this.reportedTime,
    required this.phoneNumber,
  });
}

enum UrgencyLevel { critical, high, medium, low }