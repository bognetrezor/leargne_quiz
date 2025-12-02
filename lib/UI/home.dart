import 'package:flutter/material.dart';
import 'package:navigation_with_bloc/UI/profilEdit/profil.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> catNames = [
    "Histoire",
    'Géographie',
    'Science et Technologie',
    'Sport et Loisir',
    'Science naturelle',
    'Art et Musique',
  ];

  List<Color> catColors = [
    Color(0xFFFFCF2F),
    Color(0xFF6FE08D),
    Color(0xFF61BDFD),
    Color(0xFFFC7F7F),
    Color(0xFFCB84FB),
    Color(0xFF78E667),
  ];

  List<Icon> catIcons = [
    Icon(Icons.book, color: Colors.white, size: 30),
    Icon(Icons.public, color: Colors.white, size: 30),
    Icon(Icons.biotech, color: Colors.white, size: 30),
    Icon(Icons.sports, color: Colors.white, size: 30),
    Icon(Icons.science, color: Colors.white, size: 30),
    Icon(Icons.music_note, color: Colors.white, size: 30),
  ];

  void onCategoryTap(int index) {
    switch (index) {
      case 0:
        break;
      case 1:
        break;
      case 2:

        //  const HomeScreen();
        // print('Free Course selected');

        break;
      case 3:
        print('BookStore selected');
        break;
      case 4:
        print('Live Course selected');
        break;
      case 5:
        print('LeaderBoard selected');
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => ProfileCreationScreen()));
        break;
      default:
        print('Unknown category');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      height: double.infinity,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.indigo,
            Colors.purple,
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            SizedBox(
              height: 100,
            ),
            Text(
              'Veuillez choisir votre option pour debuter',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black.withOpacity(0.8),
              ),
            ),
            SizedBox(height: 25), // Espacement entre le texte et la grille
            Expanded(
              child: GridView.builder(
                itemCount: catNames.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:
                      2, // Ajusté pour s'assurer qu'il y a suffisamment d'espace vertical
                  crossAxisSpacing: 15.0,
                  mainAxisSpacing: 15.0,
                  childAspectRatio:
                      1.2, // Ajusté pour éviter le débordement vertical
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => onCategoryTap(index),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: catColors[index],
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: catIcons[index],
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          catNames[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
