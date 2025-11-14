// pages/authorized_access_list_page.dart
import 'package:flutter/material.dart';
import '/widgets/widreutilisable.dart';
import '/infopages/userinfo/formajoutusr.dart';

class AuthorizedAccessListPage extends StatefulWidget {
  const AuthorizedAccessListPage({Key? key}) : super(key: key);

  @override
  _AuthorizedAccessListPageState createState() => _AuthorizedAccessListPageState();
}

class _AuthorizedAccessListPageState extends State<AuthorizedAccessListPage> {
  List<Map<String, dynamic>> authorizedUsers = [
    {
      'name': 'Admin User',
      'email': 'admin@candela.com.tn',
      'role': 'Admin',
      'site': 'mezghanni', // <--- Ajout du champ 'site'
      'icon': Icons.admin_panel_settings,
      'color': Colors.teal
    },
    {
      'name': 'Technician 1',
      'email': 'tech1@candela.com.tn',
      'role': 'Technician',
      'site': 'Systemes-B', // <--- Ajout du champ 'site'
      'icon': Icons.engineering,
      'color': Colors.orange
    },
    {
      'name': 'Viewer',
      'email': 'view@candela.com.tn',
      'role': 'Viewer',
      'site': 'Systemes-A', // <--- Ajout du champ 'site'
      'icon': Icons.visibility,
      'color': Colors.blue
    },
  ];

  IconData _getIconForRole(String role) {
    switch (role) {
      case 'Admin':
        return Icons.admin_panel_settings;
      case 'Technician':
        return Icons.engineering;
      case 'Viewer':
        return Icons.visibility;
      default:
        return Icons.person;
    }
  }

  Color _getColorForRole(String role) {
    switch (role) {
      case 'Admin':
        return Colors.teal;
      case 'Technician':
        return Colors.orange;
      case 'Viewer':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Authorized Access List'),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        foregroundColor: Colors.black,
        backgroundColor:  const Color.fromARGB(255, 252, 250, 250),
      ),
      body: ListView.builder(
        itemCount: authorizedUsers.length,
        itemBuilder: (context, index) {
          final user = authorizedUsers[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: buildUserCard(
              user['name'],
              user['role'],
              user['site'] ?? 'Site non défini',
              user['email'],
              user['icon'],
              user['color'],
              () {
                final userRole = user['role'];
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(user['name']),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          title: const Text("Modifier les informations"),
                          leading: const Icon(Icons.edit),
                          onTap: () async {
                            Navigator.pop(context);
                            final updatedUser = await showDialog<Map<String, dynamic>>(
                              context: context,
                              builder: (_) => UserFormDialog(user: user),
                            );
                            if (updatedUser != null) {
                              setState(() {
                                authorizedUsers[index] = {
                                  ...updatedUser,
                                  'icon': _getIconForRole(updatedUser['role']),
                                  'color': _getColorForRole(updatedUser['role']),
                                };
                              });
                            }
                          },
                        ),
                        if (userRole == 'Admin' || userRole == 'Technician'|| userRole == 'Viewer')
                          ListTile(
                            title: const Text("Révoquer l'accès"),
                            leading: const Icon(Icons.block, color: Colors.red),
                            onTap: () {
                              Navigator.pop(context);
                              setState(() {
                                authorizedUsers.removeAt(index);
                              });
                            },
                          ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        child: const Text("Annuler"),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newUser = await showDialog<Map<String, dynamic>>(
            context: context,
            builder: (_) => const UserFormDialog(),
          );
          if (newUser != null) {
            setState(() {
              authorizedUsers.add({
                ...newUser,
                'icon': _getIconForRole(newUser['role']),
                'color': _getColorForRole(newUser['role']),
              });
            });
          }
        },
        backgroundColor: const Color.fromARGB(146, 146, 155, 153),
        child: const Icon(Icons.person_add, color: Color.fromARGB(255, 53, 51, 51)),
      ),
    );
  }
}