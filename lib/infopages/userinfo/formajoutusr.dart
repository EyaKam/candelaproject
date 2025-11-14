// infopages/userinfo/formajoutusr.dart
import 'package:flutter/material.dart';

class UserFormDialog extends StatefulWidget {
  final Map<String, dynamic>? user;

  const UserFormDialog({Key? key, this.user}) : super(key: key);

  @override
  _UserFormDialogState createState() => _UserFormDialogState();
}

class _UserFormDialogState extends State<UserFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _email;
  late String _site; // Variable pour le "site de visite"
  late String _role;

  @override
  void initState() {
    super.initState();
    _name = widget.user?['name'] ?? '';
    _email = widget.user?['email'] ?? '';
    _site = widget.user?['site'] ?? ''; // Initialisation du site de visite
    _role = widget.user?['role'] ?? 'Viewer';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.user == null ? 'Ajouter un utilisateur' : 'Modifier ${widget.user!['name']}'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Nom', border: OutlineInputBorder()),
                onSaved: (value) => _name = value!,
                validator: (value) => value!.isEmpty ? 'Veuillez entrer un nom' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _email,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                onSaved: (value) => _email = value!,
                validator: (value) => value!.isEmpty ? 'Veuillez entrer un email' : null,
              ),
              const SizedBox(height: 16),
              // Nouveau champ de saisie pour le "site de visite"
              TextFormField(
                initialValue: _site,
                decoration: const InputDecoration(labelText: 'Visit Site', border: OutlineInputBorder()),
                onSaved: (value) => _site = value!,
                validator: (value) => value!.isEmpty ? 'Veuillez entrer un site de visite' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _role,
                decoration: const InputDecoration(labelText: 'Rôle', border: OutlineInputBorder()),
                items: ['Admin', 'Technician', 'Viewer']
                    .map((role) => DropdownMenuItem(value: role, child: Text(role)))
                    .toList(),
                onChanged: (value) => setState(() => _role = value!),
                onSaved: (value) => _role = value!,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          child: const Text('Annuler'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        TextButton(
          child: Text(widget.user == null ? 'Ajouter' : 'Enregistrer'),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              // Renvoie les données avec le nouveau champ "site de visite"
              Navigator.of(context).pop({
                'name': _name,
                'email': _email,
                'site': _site, // Ajout du site de visite
                'role': _role,
              });
            }
          },
        ),
      ],
    );
  }
}
