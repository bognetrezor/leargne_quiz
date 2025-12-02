import 'dart:async'; // Pour utiliser Timer
import 'package:flutter/material.dart';
import 'package:navigation_with_bloc/UI/validator_logic/categorie.dart';
import 'package:navigation_with_bloc/data/data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;
  late Timer _colorTimer;

  List<Color> textColors = [
    Colors.green,
    Colors.red,
    Colors.yellow,
  ];

  int _currentColorIndex = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    _colorAnimation = ColorTween(
      begin: textColors[_currentColorIndex],
      end: textColors[(_currentColorIndex + 1) % textColors.length],
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _colorTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _currentColorIndex = (_currentColorIndex + 1) % textColors.length;
        _colorAnimation = ColorTween(
          begin: textColors[_currentColorIndex],
          end: textColors[(_currentColorIndex + 1) % textColors.length],
        ).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut,
        ));
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _colorTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Les données de catégories, icônes et couleurs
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 80),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: AnimatedBuilder(
                  animation: _colorAnimation,
                  builder: (context, child) {
                    return Text(
                      'Veuillez sélectionner votre option pour débuter',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _colorAnimation.value ??
                            Colors.black.withOpacity(0.8),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: catNames.length,
                padding: EdgeInsets.all(15),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15.0,
                  mainAxisSpacing: 15.0,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategorySetScreen(
                                category: Data.categories[index]),
                          ));
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ScaleTransition(
                          scale: Tween<double>(begin: 1.0, end: 1.1)
                              .animate(CurvedAnimation(
                            parent: _controller,
                            curve: Curves.easeInOut,
                          )),
                          child: Container(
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
            ],
          ),
        ),
      ),
    );
  }
}
