import 'package:flutter/material.dart';
import 'package:navigation_with_bloc/UI/profilEdit/profil.dart';
import 'package:navigation_with_bloc/UI/start.dart';

class UserProfileScreen extends StatefulWidget {
  @override
  _UserProfileScreenState createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final TextEditingController _pseudoController = TextEditingController();

  @override
  void dispose() {
    _pseudoController.dispose();
    super.dispose();
  }

  void _continue() {
    String pseudo = _pseudoController.text;
    if (pseudo.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileCreationScreen(),
        ),
      );
    } else {
      // Afficher une pop-up si le champ pseudo est vide
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Pseudo requis'),
          content: Text('Veuillez entrer votre pseudo.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _skip() {
    print('Sauter l\'étape de création de pseudo');
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Start(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        height: double.infinity,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.lightBlueAccent,
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Créer un pseudo',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Text(
                  'Pour votre profil de jeu',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 60),
                TextField(
                  controller: _pseudoController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Entrez votre pseudo',
                    filled: true, // Active le fond de saisie
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color:
                              Colors.white), // Bordure quand le champ est actif
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color:
                              Colors.white), // Bordure quand le champ est focus
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Vous pouvez revenir à cette étape plus tard.',
                  style: TextStyle(
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 330),
                Container(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _continue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(8.0), // Rayon des coins
                      ),
                    ),
                    child: Text(
                      'Continuer',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _skip,
                  child: Text('Sauter'),
                ),
              ],
            ),
          ),
        ),
      ),
      
    );
  }
}
