import 'package:flutter/material.dart';
import 'package:navigation_with_bloc/UI/logic_seeting/theme_notifier.dart';
import 'package:provider/provider.dart';
// Assurez-vous d'importer votre ThemeNotifier

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _soundEnabled = true;
  double _soundVolume = 0.5;
  String _difficulty = 'Normal';
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Réglages'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Son
            Text(
              'Son',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SwitchListTile(
              title: Text('Activer le son'),
              value: _soundEnabled,
              onChanged: (bool value) {
                setState(() {
                  _soundEnabled = value;
                });
              },
            ),
            if (_soundEnabled)
              Slider(
                value: _soundVolume,
                min: 0.0,
                max: 1.0,
                divisions: 10,
                label: '${(_soundVolume * 100).round()}%',
                onChanged: (double value) {
                  setState(() {
                    _soundVolume = value;
                  });
                },
              ),
            SizedBox(height: 30),

            // Section Difficulté
            Text(
              'Difficulté',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            DropdownButton<String>(
              value: _difficulty,
              items:
                  <String>['Facile', 'Normal', 'Difficile'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _difficulty = newValue!;
                });
              },
            ),
            SizedBox(height: 30),

            // Section Thème
            Text(
              'Thème',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SwitchListTile(
              title: Text('Mode sombre'),
              value: _isDarkMode,
              onChanged: (bool value) {
                setState(() {
                  _isDarkMode = value;
                  themeNotifier.switchTheme(_isDarkMode);
                });
              },
            ),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Enregistrer les paramètres
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('Paramètres sauvegardés'),
                  ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0), // Rayon des coins
                  ),
                ),
                child: Text(
                  'Sauvegarder',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
