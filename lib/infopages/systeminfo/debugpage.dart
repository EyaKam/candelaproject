import 'package:flutter/material.dart';
import '/infopages/systeminfo/basicfunctpage.dart';
import '/infopages/systeminfo/motorparameterpage.dart';
import '/infopages/systeminfo/keypaddisplaypage.dart';
import '/infopages/systeminfo/specialparpage.dart';

class ParameterDebuggingPage extends StatelessWidget {
  const ParameterDebuggingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_ParameterItem> items = [
      _ParameterItem(code: 'F0', title: 'Basic function'),
      _ParameterItem(code: 'F2', title: 'Motor parameters'),
      _ParameterItem(code: 'F7', title: 'Keypad and display'),
      _ParameterItem(code: 'FD', title: 'Special parameters of solar water pump'),
    ];

    // Define a consistent theme for the page
    final Color primaryColor = Colors.blue;
    final Color backgroundColor = Colors.grey.shade200;

    return Scaffold(
      backgroundColor: backgroundColor, // Light gray background for the body
      appBar: AppBar(
        title: const Text("Parameter Debugging"),
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold, // Bolder title
          color: Colors.black,
        ),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 255, 252, 255), 
        elevation: 2, // Add a subtle shadow
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              child: Card(
                elevation: 4, // Add elevation for a card-like effect
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1), // Lighter background with transparency
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: primaryColor.withOpacity(0.3)), // Subtle border
                    ),
                    child: Text(
                      item.code,
                      style: TextStyle(
                        color: primaryColor, // Use the accent color for the text
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600, // Semi-bold title
                      fontSize: 16,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: Colors.grey.shade600,
                  ),
                  onTap: () {
                    // Retain existing navigation logic
                    if (item.code == 'F0') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => BasicFunctionPage()),
                      );
                    } else if (item.code == 'F2') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MotorParametersPage()),
                      );
                    } else if (item.code == 'F7') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const KeypadDisplayPage()),
                      );
                    } else if (item.code == 'FD') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SpecialParametersPage()),
                      );
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ParameterItem {
  final String code;
  final String title;

  _ParameterItem({required this.code, required this.title});
}