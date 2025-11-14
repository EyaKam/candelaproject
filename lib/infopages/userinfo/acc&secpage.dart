import 'package:flutter/material.dart';
import '/widgets/widreutilisable.dart'; // Import de ton widget réutilisable

class AccountAndSecurityPage extends StatelessWidget {
  const AccountAndSecurityPage({super.key});

  void _confirmDeleteAccount(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
         title: const Row(
          children: [
            Icon(Icons.delete_forever, color: Color.fromARGB(255, 243, 33, 33)),
            SizedBox(width: 3),
            Text(
              "Supprimer le compte",
              style: TextStyle(color: Color.fromARGB(255, 41, 41, 41), fontSize: 21),
            ),
          ],
        ),
        content: const Text(
          "Êtes-vous sûr de vouloir supprimer votre compte ? Cette action est irréversible.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(
              "Annuler",
              style: TextStyle(color: Color.fromARGB(255, 85, 84, 84),fontSize: 16), // couleur noire
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.grey[400], // Fond gris clair
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // Bord arrondi style "pill"
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Compte supprimé")),
              );
            },
            child: const Text(
              "Supprimer",
              style: TextStyle(color: Color.fromARGB(255, 41, 41, 41),fontSize: 16), // Texte noir
            ),
          ),
        ],
      ),
    );
  }

  void _changePassword(BuildContext context) {
    final TextEditingController currentPasswordController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Row(
          children: [
            Icon(Icons.lock_outline, color: Colors.blue),
            SizedBox(width: 3),
            Text(
              "Changer le mot de passe",
              style: TextStyle(color: Color.fromARGB(255, 41, 41, 41), fontSize: 21),
            ),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Champ mot de passe actuel
                TextFormField(
                  controller: currentPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Mot de passe actuel",
                    prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.blue, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Veuillez saisir votre mot de passe actuel";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                
                // Champ nouveau mot de passe
                TextFormField(
                  controller: newPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Nouveau mot de passe",
                    prefixIcon: const Icon(Icons.lock_outline, color: Colors.green),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.blue, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Veuillez saisir un nouveau mot de passe";
                    }
                    if (value.length < 6) {
                      return "Le mot de passe doit contenir au moins 6 caractères";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                
                // Champ confirmation mot de passe
                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Confirmer le nouveau mot de passe",
                    prefixIcon: const Icon(Icons.lock_reset, color: Colors.orange),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.blue, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Veuillez confirmer votre nouveau mot de passe";
                    }
                    if (value != newPasswordController.text) {
                      return "Les mots de passe ne correspondent pas";
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          // Bouton Annuler
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: const Text(
              "Annuler",
              style: TextStyle(color: Color.fromARGB(255, 102, 102, 102), fontSize: 16),
            ),
          ),
          
          // Bouton Enregistrer
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                // Ici tu peux ajouter la logique pour changer le mot de passe
                // Par exemple : appel API, sauvegarde locale, etc.
                
                Navigator.of(ctx).pop();
                
                // Afficher un message de succès
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 8),
                        Text("Mot de passe modifié avec succès !"),
                      ],
                    ),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
                
                // Nettoyer les contrôleurs
                currentPasswordController.dispose();
                newPasswordController.dispose();
                confirmPasswordController.dispose();
              }
            },
            child: const Text(
              "Enregistrer",
              style: TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Account and Security"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          buildStatusCard(
            "Changer le mot de passe",
            '',
            '',
            Icons.lock_outline,
            Colors.blue,
            () {
              _changePassword(context); // Appel de la fonction de changement de mot de passe
            },
            true,
          ),
          const SizedBox(height: 8),
          buildStatusCard(
            "Supprimer le compte",
            '',
            '',
            Icons.delete_forever,
            Colors.red,
            () {
              _confirmDeleteAccount(context);
            },
            true,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}