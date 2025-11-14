import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RemoteControlPage extends StatefulWidget {
  const RemoteControlPage({Key? key}) : super(key: key);

  @override
  State<RemoteControlPage> createState() => _RemoteControlPageState();
}

class _RemoteControlPageState extends State<RemoteControlPage> {
  final TextEditingController _moduleController = TextEditingController();
  bool _isNextButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _moduleController.addListener(_validateInput);
  }

  @override
  void dispose() {
    _moduleController.removeListener(_validateInput);
    _moduleController.dispose();
    super.dispose();
  }

  void _validateInput() {
    setState(() {
      _isNextButtonEnabled = _moduleController.text.trim().isNotEmpty;
    });
  }

  void _scanCode() {
    // Simulation de scan de code QR/Barcode
    const String simulatedCode = '123456789012345';
    _moduleController.text = simulatedCode;
    
    // Afficher un feedback visuel
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code scanné avec succès'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _proceedNext() {
    if (_moduleController.text.trim().isNotEmpty) {
      String moduleCode = _moduleController.text.trim();
      
      // Ici vous pouvez ajouter la logique pour traiter le code
      print('Code du module: $moduleCode');
      
      // Exemple: naviguer vers la page suivante
      // Navigator.push(context, MaterialPageRoute(builder: (context) => NextPage()));
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Traitement du code: $moduleCode'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 24,
          ),
        ),
        title: const Text(
          'Remote Control',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: Column(
        children: [
          // Contenu principal
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  
                  // Titre Module SN/DTU-IMEI
                  const Text(
                    'Module SN/DTU-IMEI',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Champ de saisie avec bouton scan
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _moduleController,
                      decoration: InputDecoration(
                        hintText: 'Enter module SN/IMEI code',
                        hintStyle: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(12),
                          child: GestureDetector(
                            onTap: _scanCode,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.blue,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Icon(
                                Icons.crop_free,
                                color: Colors.blue,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _isNextButtonEnabled ? _proceedNext() : null,
                    ),
                  ),
                  
                  // Espace flexible pour pousser le bouton vers le bas
                  const Spacer(),
                ],
              ),
            ),
          ),
          
          // Bouton Next en bas
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: _isNextButtonEnabled ? _proceedNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isNextButtonEnabled ? Colors.blue : Colors.grey.shade300,
                foregroundColor: _isNextButtonEnabled ? Colors.white : Colors.grey.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: _isNextButtonEnabled ? 2 : 0,
              ),
              child: const Text(
                'Next',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          
          // Espace pour la navigation système (similaire à l'image)
          Container(
            height: 50,
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade600,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade600,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.grey.shade400,
                      width: 2,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_back,
                  color: Colors.grey.shade600,
                  size: 28,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Widget pour la barre de statut personnalisée (optionnel)
class CustomStatusBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 30, left: 16, right: 16, bottom: 8),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Côté gauche - Heure et icônes
          Row(
            children: [
              const Text(
                '3:44',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: Colors.yellow,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt,
                  size: 12,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 16,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
          
          // Côté droit - Signal et batterie
          Row(
            children: [
              const Icon(Icons.signal_cellular_4_bar, size: 16),
              const SizedBox(width: 4),
              const Text('4G', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(width: 4),
              const Icon(Icons.signal_cellular_4_bar, size: 16),
              const SizedBox(width: 8),
              const Icon(Icons.battery_std, size: 20),
              const Text('75%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}