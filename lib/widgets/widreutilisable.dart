// widgets/widreutil.dart
import 'package:flutter/material.dart';

Widget buildStatusCard(
  String title,
  String value,
  String unit,
  IconData icon,
  Color color,
  [VoidCallback? onTap, bool isCompact = false]
) {
  ValueNotifier<bool> isPressed = ValueNotifier(false);

  final cardContent = ValueListenableBuilder<bool>(
    valueListenable: isPressed,
    builder: (context, pressed, _) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(20),
        //margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: pressed ? Colors.grey.shade400 : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: isCompact
            ? Row(
                children: [
                  Icon(icon, color: color),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, color: Colors.white, size: 18),
                      ),
                      Text(
                        value,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                  if (unit.isNotEmpty)
                    Text(
                      unit,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[400],
                      ),
                    ),
                ],
              ),
      );
    },
  );

  return Material(
    color: Colors.transparent,
    borderRadius: BorderRadius.circular(16),
    child: GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: (_) => isPressed.value = true,
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120));
        isPressed.value = false;
        onTap?.call();
      },
      onTapCancel: () => isPressed.value = false,
      child: cardContent,
    ),
  );
}

//nouvelle fonction pour carte user 
Widget buildUserCard(
  String name,
  String role,
  String site,
  String email,
  IconData icon,
  Color color,
  VoidCallback onTap,
) {
  ValueNotifier<bool> isPressed = ValueNotifier(false);

  final cardContent = ValueListenableBuilder<bool>(
    valueListenable: isPressed,
    builder: (context, pressed, _) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: pressed ? Colors.grey.shade400 : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$name ($role)',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Affiche le site et l'email en tant que sous-titres
                  Text(
                    'Site: $site',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    email,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      );
    },
  );

  return Material(
    color: Colors.transparent,
    borderRadius: BorderRadius.circular(16),
    child: GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: (_) => isPressed.value = true,
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120));
        isPressed.value = false;
        onTap.call();
      },
      onTapCancel: () => isPressed.value = false,
      child: cardContent,
    ),
  );
}

//nouvelle fonction pour settings carte 
Widget buildSettingCard({
  required String title,
  required IconData icon,
  required Color iconColor,
  required Widget trailingWidget, // Renommé pour plus de clarté
  VoidCallback? onTap, // Ajout du paramètre onTap
}) {
  return Card(
    elevation: 4.0, // Ajoute une ombre subtile pour l'effet de carte
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15.0), // Coins arrondis
    ),
    child: InkWell( // Utilisez InkWell pour gérer l'action onTap
      onTap: onTap,
      borderRadius: BorderRadius.circular(15.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0), // Padding ajusté
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: iconColor.withOpacity(0.1), // Arrière-plan de l'icône
              child: Icon(icon, color: iconColor), // Icône colorée
            ),
            const SizedBox(width: 16), // Espacement ajusté
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            trailingWidget,
          ],
        ),
      ),
    ),
  );
}

