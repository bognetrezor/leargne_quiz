import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:navigation_with_bloc/UI/botton_navigation_bar/view.dart';

class ProfileCreationScreen extends StatefulWidget {
  @override
  _ProfileCreationScreenState createState() => _ProfileCreationScreenState();
}

class _ProfileCreationScreenState extends State<ProfileCreationScreen> {
  File? _profileImage;
  File? _backgroundImage;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  Future<void> _pickImage({required bool isBackground}) async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        if (isBackground) {
          _backgroundImage = File(pickedFile.path);
        } else {
          _profileImage = File(pickedFile.path);
        }
      });
    }
  }

  void _allerJouer() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const ViewPage(),
      ),
    );
  }

  void _enregistrerProfil() {
    if (_nameController.text.isEmpty) {
      // Afficher un message d'erreur si le champ "Nom" n'est pas rempli
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Champ requis'),
          content:
              Text('Veuillez remplir le champ "Nom" avant d\'enregistrer.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
    } else {
      // Effectuer l'enregistrement du profil
      _allerJouer();
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            _allerJouer();
          },
        ),
        title: Text('Éditer votre profil'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topLeft,
              children: [
                GestureDetector(
                  onTap: () => _pickImage(isBackground: true),
                  child: Container(
                    height: 200,
                    width: size.width,
                    decoration: BoxDecoration(
                      color: Colors.black, // Couleur noire par défaut
                      image: _backgroundImage != null
                          ? DecorationImage(
                              image: FileImage(_backgroundImage!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: _backgroundImage == null
                        ? Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 40,
                          )
                        : null,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 140, left: 20),
                  child: GestureDetector(
                    onTap: () => _pickImage(isBackground: false),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor:
                          Colors.grey[300], // Couleur de fond grise
                      child: _profileImage == null
                          ? Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 30,
                            )
                          : CircleAvatar(
                              radius: 48,
                              backgroundImage: FileImage(_profileImage!),
                            ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30), // Espacement entre le rectangle et les champs
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Nom',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20), // Espacement entre les champs
                  TextField(
                    controller: _bioController,
                    decoration: InputDecoration(
                      labelText: 'Bio',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  SizedBox(
                      height:
                          100), // Espacement entre le champ "Bio" et le bouton
                  ElevatedButton(
                    onPressed: _enregistrerProfil,
                    child: Text(
                      'Enregistrer',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(8.0), // Rayon des coins
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
