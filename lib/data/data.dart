import 'package:flutter/material.dart';
import 'package:navigation_with_bloc/model/model.dart';

class Data {
  static List<Category> categories = [
    Category(
      name: 'Histoire',
      icon: Icons.book, // Utilisez une icône pour Flutter
      quizSets: [
        QuizSet(
          name: 'Histoire du cameroun',
          questions: [
            Question(
              'Qui était Ruben Um Nyobè ?',
              [
                'Un écrivain camerounais',
                'Un leader indépendantiste camerounais',
                'Un chanteur camerounais',
                'Un joueur de football camerounais',
              ],
              1,
            ),
            Question(
              'Quel rôle a joué Félix-Roland Moumié dans l histoire du Cameroun ?',
              [
                'Président de la République',
                'Leader indépendantiste',
                'Chanteur',
                'Acteur de cinema camerounais',
              ],
              1,
            ),
            Question(
              ' Qui était Ahmadou Ahidjo ?',
              [
                "Un roi traditionnel",
                'Un joueur de football camerounais',
                'Un chef de l État camerounais',
                'Un chef religieux ',
              ],
              2,
            ),
            Question(
              'Qui était Martin Paul Samba ?',
              [
                'Un ecrivain camerounais',
                'un artiste ',
                'Un Scientifique Camerounais ',
                'Un leader de la résistance contre la colonisation allemande',
              ],
              3,
            ),
            Question(
              'Quelle figure historique est connue pour son opposition à la colonisation française au Cameroun ?',
              [
                'Félix-Roland Moumié',
                'Ahmadou Ahidjo',
                'Ruben Um Nyobè',
                'Martin Paul Samba',
              ],
              2,
            ),
            Question(
              'Qui était John Ngu Foncha ?',
              [
                'un explorateur francais',
                'Un leader indépendantiste au cameroun britannique',
                ' Un Chef Traditionnel',
                'un chef religieux',
              ],
              1,
            ),

            Question(
              'Qui est connue pour avoir ete un des premiers a poser une opposition a la colonisation allemande?',
              [
                'Alfred Saker',
                'Auguste Manga Ndoumbe',
                ' Martin Paul Samba',
                'Charle Atangana',
              ],
              1,
            ),

            Question(
              'Qui était Albert Ndongmo?',
              [
                'Un écrivain',
                'Un prêtre catholique et militant',
                ' Un leader politique',
                'Un architecte',
              ],
              1,
            ),
            Question(
              'en quel annnee Paul Biya est arrive au pouvoir au cameroun ?',
              [
                '1969',
                '1974',
                '1982',
                '1984',
              ],
              2,
            ),

            Question(
              'Quel Est La date de l Execution de Douala Manga Bell Par les Allemands   ?',
              [
                '08 Aout 1914',
                '09 Septembre 1889 ',
                ' 06 Octobre 1933',
                '05 Mars 1774 ',
              ],
              0,
            ),

            // Ajoutez d'autres questions
          ],
        ),
        QuizSet(
          name: 'Histoire des resistants Africains au colonialisme',
          questions: [
            Question(
              'Qui était Patrice Lumumba ?',
              [
                'Un président du Ghana',
                'Un premier ministre du Congo',
                'Un empereur d Éthiopie',
                'Un révolutionnaire cubain',
              ],
              1,
            ),
            Question(
              'Quelle est la contribution de Kwame Nkrumah dans l histoire africaine ?',
              [
                'Architecte de la Tour Eiffel',
                'Premier homme à marcher sur la lune',
                'Leader de l indépendance du Ghana',
                'Découvreur du pénicilline',
              ],
              2,
            ),
            Question(
              'Qui était Nelson Mandela ?',
              [
                'Un Avocat',
                'Un Leader anti-apartheid',
                'Un Acteur',
                'Un Comedien',
              ],
              1,
            ),
            Question(
              ' Quelle femme est célèbre pour son rôle dans la résistance algérienne ?',
              [
                'Fatimata Diawara',
                'Bejaili Boumediene',
                'Fatma NSoumer',
                'Kenza Dali'
              ],
              2,
            ),
            Question(
              'Qui a fondé le Parti national africain du Kenya et a joué un rôle crucial dans l indépendance du Kenya ?',
              [
                'Nelson Mandela',
                'Jomo Kenyatta',
                'Robert Mugabe',
                'Haile Selassie'
              ],
              1,
            ),

            Question(
              'Qui était Amílcar Cabral ?',
              [
                'Un écrivain français',
                'Un président américain',
                'Un explorateur polaire',
                'Un leader de la décolonisation en Guinée-Bissau'
              ],
              3,
            ),

            Question(
              'Qui était  Thomas Sankara ?',
              [
                'Un leader de la décolonisation en Guinée-Bissau',
                'Un président du Ghana',
                'Un président du Burkina Faso',
                'Un président du Congo'
              ],
              2,
            ),
            Question(
              'Qui était Houari Boumédiène ?',
              [
                'Un riche marocain',
                'Un Dictateur Africain',
                'Président de l\'Algérie',
                'Un Grand Économiste'
              ],
              2,
            ),
            Question(
              'Qui était  Samora Machel ?',
              [
                'Un leader de la décolonisation en Guinée-Bissau',
                'Un président du Ghana',
                'Un président du Burkina Faso',
                'Un président du Mozambique'
              ],
              3,
            ),
            Question(
              'Qui était Dedan Kimathi ?',
              [
                'Un leader du mouvement Mau Mau au Kenya',
                'Un président ougandais',
                'Un roi éthiopien',
                'Un poète nigérian'
              ],
              1,
            ),

            // Ajoutez d'autres questions
          ],
        ),
        // Ajoutez plus de quiz sets pour Flutter
      ],
    ),
    Category(
      name: 'Geographie',
      icon: Icons.public, // Utilisez une icône pour React Native
      quizSets: [
        QuizSet(
          name: 'Quiz Set 1',
          questions: [
            Question('Quelle est la capitale du Cameroun ?',
                ["Yaoundé", "Douala", "Bamenda", "Garoua"], 0),
            Question(
                'Quel est le plus haut sommet du Cameroun ?',
                [
                  "Mont Cameroun",
                  "Mont Manengouba",
                  "Mont Oku",
                  "Mont Bamboutos"
                ],
                0),
            Question('Quel fleuve traverse la ville de Douala ?',
                ["Wouri", "Sanaga", "Benue", "Logone"], 0),
            Question(
                'Quelle est la plus grande ville du Cameroun en termes de population ?',
                ["Douala", "Yaoundé", "Bamenda", "Bafoussam"],
                0),
            Question('Dans quelle région se trouve le parc national de Waza ?',
                ["Extrême-Nord", "Nord", "Adamaoua", "Est"], 0),
            Question('Quel est le principal port du Cameroun ?',
                ["Douala", "Kribi", "Limbe", "Garoua"], 0),
            Question(
                'Quelle région est connue pour ses plantations de bananes et de cacao ?',
                ["Sud-Ouest", "Littoral", "Centre", "Nord-Ouest"],
                0),
            Question('Quel est le lac volcanique le plus connu du Cameroun ?',
                ["Lac Nyos", "Lac Tison", "Lac Chad", "Lac Awing"], 0),
            Question(
                'Quelle région du Cameroun est réputée pour ses montagnes et ses paysages pittoresques ?',
                ["Nord-Ouest", "Extrême-Nord", "Sud", "Adamaoua"],
                0),
            Question(
                'Quelle est la langue officielle du Cameroun, en plus du français ?',
                ["Anglais", "Espagnol", "Allemand", "Portugais"],
                0)
          ],
        ),
        QuizSet(
          name: 'Quiz Set 2',
          questions: [
            Question(
                'Quel est le plus grand désert du monde situé en Afrique ?',
                ["Sahara", "Kalahari", "Namib", "Gobi"],
                0),
            Question('Quel est le fleuve le plus long d\'Afrique ?',
                ["Niger", "Congo", "Nil", "Zambèze"], 2),
            Question(
                'Quel est le plus grand lac d\'Afrique ?',
                ["Lac Victoria", "Lac Tanganyika", "Lac Malawi", "Lac Tchad"],
                0),
            Question(
                'Quel est le point culminant de l\'Afrique ?',
                [
                  "Mont Kilimandjaro",
                  "Mont Kenya",
                  "Mont Elgon",
                  "Mont Simien"
                ],
                0),
            Question('Quel pays africain est enclavé par l\'Afrique du Sud ?',
                ["Lesotho", "Swaziland", "Namibie", "Botswana"], 0),
            Question(
                'Quel est le plus grand pays d\'Afrique par sa superficie ?',
                ["Algérie", "Soudan", "Congo", "Libye"],
                0),
            Question(
                'Quel est le détroit qui sépare l\'Afrique de l\'Europe ?',
                [
                  "Détroit de Gibraltar",
                  "Détroit de Bab-el-Mandeb",
                  "Détroit de Béring",
                  "Détroit de Magellan"
                ],
                0),
            Question('Quelle est la capitale de l\'Égypte ?',
                ["Le Caire", "Alexandrie", "Assouan", "Louxor"], 0),
            Question('Quelle île africaine est la plus grande du monde ?',
                ["Madagascar", "Seychelles", "Maurice", "Cap-Vert"], 0),
            Question('Quel fleuve traverse la ville de Kinshasa ?',
                ["Congo", "Nil", "Niger", "Limpopo"], 0)

            // Ajoutez des questions pour Quiz Set 2 de React Native
          ],
        ),
      ],
    ),
    Category(
      name: 'Science Et Technologie',
      icon: Icons
          .biotech, // Utilisez une icône pour Python (ajoutez une icône personnalisée si nécessaire)
      quizSets: [
        QuizSet(
          name: 'Quiz Set 1',
          questions: [
            Question(
                'Quel pays africain a lancé le premier satellite national en 2009 ?',
                ["Nigéria", "Ghana", "Afrique du Sud", "Égypte"],
                0),
            Question(
                'Quel est le nom de l\'institut de recherche sur l\'espèce humaine situé en Afrique du Sud ?',
                [
                  "Institut de Médecine Génétique de Johannesburg",
                  "Institut de Recherche de Pretoria",
                  "Institut de Biotechnologie de Cape Town",
                  "Institut de Médecine Génétique de Durban"
                ],
                1),
            Question(
                'Quel pays africain est connu pour son projet de construction d\'un supercalculateur en 2020 ?',
                ["Kenya", "Nigeria", "Afrique du Sud", "Maroc"],
                2),
            Question(
                'Quel est le nom du projet de recherche pour la technologie de l\'information soutenu par l\'Union africaine ?',
                [
                  "Programme d\'Innovation Technologique",
                  "Initiative Africaine pour la Technologie",
                  "Partenariat pour la Recherche Technologique",
                  "Forum Technologique Africain"
                ],
                1),
            Question(
                'Quel est le nom du robot développé par le Maroc pour explorer le désert ?',
                ["ROBOT A", "ROBOT M", "ROBOT D", "ROBOT MAR"],
                1),
            Question(
                'Quel pays africain a lancé une plateforme de télé-médecine en 2019 ?',
                ["Rwanda", "Ghana", "Éthiopie", "Sénégal"],
                0),
            Question(
                'Quel est le nom de la première femme ingénieur en informatique d\'Afrique, originaire du Cameroun ?',
                [
                  "Imane Ben Salah",
                  "Kandace Williams",
                  "Rebecca Enonchong",
                  "Fatoumata Diallo"
                ],
                2),
            Question(
                'Quel pays est le leader africain dans le domaine de l\'énergie solaire ?',
                ["Éthiopie", "Égypte", "Maroc", "Nigeria"],
                2),
            Question(
                'Quel est le nom de la première entreprise africaine de biotechnologie à avoir reçu un financement international significatif ?',
                ["Biovac", "African Bio", "Genomics Africa", "BioEden"],
                0),
            Question(
                'Quel est le projet phare du Kenya dans le domaine des technologies de l\'information ?',
                ["M-Pesa", "Ushahidi", "Jumia", "Safaricom"],
                1)
          ],
        ),
        QuizSet(
          name: 'Quiz Set 2',
          questions: [
            Question(
                'Quel est le nom du satellite lancé par le Cameroun en 2015 ?',
                ["CAMSAT-1", "CameroonSat-1", "SatCam-1", "CamerSat"],
                1),
            Question(
                'Quel est le principal centre de recherche en technologie et innovation au Cameroun ?',
                [
                  "Institut de Recherche en Technologie de Yaoundé",
                  "Institut de Recherche Technologique de Douala",
                  "Centre de Recherche en Sciences et Technologie de Garoua",
                  "Centre de Recherche en Informatique de Bafoussam"
                ],
                0),
            Question(
                'Quel est le nom de la première entreprise camerounaise spécialisée dans la fabrication de puces électroniques ?',
                ["Cameroon Electronics", "Camelec", "CamTech", "CamChip"],
                1),
            Question(
                'Quel est le projet phare du Cameroun dans le domaine de l\'énergie renouvelable ?',
                [
                  "Projet Hydroélectrique de Lom Pangar",
                  "Projet Solaire de Mbalmayo",
                  "Projet Éolien de Maroua",
                  "Projet Biomasse de Yaoundé"
                ],
                0),
            Question(
                'Quel est le nom du programme de formation en technologie destiné aux jeunes au Cameroun ?',
                [
                  "Programme d\'Informatique Jeunesse",
                  "Initiative Technologique pour Jeunes",
                  "Académie des Technologies Numériques",
                  "Cameroun Tech Academy"
                ],
                2),
            Question(
                'Quel est le domaine principal de recherche de l\'Université de Douala ?',
                [
                  "Biotechnologie",
                  "Technologie de l\'Information",
                  "Ingénierie Électronique",
                  "Énergie Renouvelable"
                ],
                1),
            Question(
                'Quel est le nom du premier robot camerounais développé pour des applications industrielles ?',
                ["RobCam", "Camerobot", "InduBot", "TechBot"],
                1),
            Question(
                'Quel est le nom du projet de télécommunication visant à améliorer la connectivité au Cameroun ?',
                ["Projet Connect Cameroon", "CamNet", "CamerCom", "TeleCam"],
                0),
            Question(
                'Quel est le principal domaine d\'application de la technologie développée par le centre de recherche en technologies agricoles au Cameroun ?',
                [
                  "Agriculture de Précision",
                  "Technologie de l\'Eau",
                  "Énergie Verte",
                  "Technologies Alimentaires"
                ],
                0),
            Question(
                'Quel est le nom du programme gouvernemental pour promouvoir l\'innovation technologique au Cameroun ?',
                [
                  "Programme d\'Innovation Camerounaise",
                  "Plan d\'Accélération Technologique",
                  "Initiative pour le Développement Technologique",
                  "Programme National pour la Technologie"
                ],
                2)
          ],
        ),
      ],
    ),
    Category(
      name: 'Sport ET Loisir',
      icon: Icons.sports,
      quizSets: [
        QuizSet(
          name: 'Quiz Set 1',
          questions: [
            Question('Quel sport est le plus populaire en Afrique ?',
                ["Football", "Basketball", "Rugby", "Athlétisme"], 0),
            Question(
                'Quel pays africain a remporté la Coupe d\'Afrique des Nations (CAN) le plus grand nombre de fois ?',
                ["Égypte", "Cameroun", "Nigeria", "Ghana"],
                0),
            Question(
                'Quel joueur africain est surnommé "Le Roi Pelé du football africain" ?',
                [
                  "Samuel Eto\'o",
                  "Didier Drogba",
                  "George Weah",
                  "Roger Milla"
                ],
                3),
            Question(
                'Quel pays africain a accueilli la Coupe du Monde de la FIFA en 2010 ?',
                ["Afrique du Sud", "Nigeria", "Égypte", "Ghana"],
                0),
            Question('Quel sport est le plus pratiqué au Kenya ?',
                ["Rugby", "Cricket", "Athlétisme", "Football"], 2),
            Question(
                'Quel est le nom de la course à pied internationale qui a lieu chaque année au Maroc ?',
                [
                  "Marathon des Sables",
                  "Course de Casablanca",
                  "Rallye de Marrakech",
                  "Marathon de Rabat"
                ],
                0),
            Question(
                'Quel joueur de football camerounais a été élu meilleur joueur africain plusieurs fois ?',
                [
                  "Samuel Eto\'o",
                  "Roger Milla",
                  "Rigobert Song",
                  "François Omam-Biyik"
                ],
                0),
            Question(
                'Quel pays est célèbre pour ses danseurs de breakdance en Afrique ?',
                ["Nigeria", "Afrique du Sud", "Sénégal", "Ghana"],
                1),
            Question(
                'Quel est le loisir traditionnel consistant à raconter des histoires ou des contes en Afrique ?',
                [
                  "Conte oral",
                  "Théâtre traditionnel",
                  "Chant folklorique",
                  "Danse traditionnelle"
                ],
                0),
            Question(
                'Quel pays africain est connu pour ses célèbres courses de chevaux ?',
                ["Maurice", "Afrique du Sud", "Tunisie", "Botswana"],
                0)
          ],
        ),
        QuizSet(
          name: 'Quiz Set 2',
          questions: [
            Question('Quel est le sport le plus populaire au Cameroun ?',
                ["Football", "Basketball", "Athlétisme", "Handball"], 0),
            Question(
                'Quel est le nom de l\'équipe nationale de football du Cameroun ?',
                [
                  "Les Lions Indomptables",
                  "Les Aigles",
                  "Les Éléphants",
                  "Les Panthères"
                ],
                0),
            Question(
                'Quel joueur camerounais est connu pour sa danse près du poteau de corner pendant la Coupe du Monde 1990 ?',
                [
                  "Roger Milla",
                  "Samuel Eto\'o",
                  "Patrick Mboma",
                  "Rigobert Song"
                ],
                0),
            Question(
                'Quel stade est le plus grand du Cameroun ?',
                [
                  "Stade Omnisports Ahmadou Ahidjo",
                  "Stade de la Réunification",
                  "Stade Japoma",
                  "Stade Mbappé Léppé"
                ],
                2),
            Question(
                'Quel sport est particulièrement populaire dans la région du Nord-Ouest au Cameroun ?',
                [
                  "Lutte traditionnelle",
                  "Course à pied",
                  "Basketball",
                  "Rugby"
                ],
                0),
            Question(
                'Quel est le nom de la compétition de football inter-écoles au Cameroun ?',
                ["Top Cup", "Coupe Top", "Coupe Top Lion", "Top Lion Cup"],
                2),
            Question(
                'Quel joueur camerounais a remporté le Ballon d\'Or africain en 1995 ?',
                [
                  "George Weah",
                  "Roger Milla",
                  "Samuel Eto\'o",
                  "Patrick Mboma"
                ],
                3),
            Question(
                'Quelle danse traditionnelle est populaire lors des festivals au Cameroun ?',
                ["Bikutsi", "Makossa", "Assiko", "Benskin"],
                0),
            Question(
                'Quel sport est populaire parmi les jeunes au Cameroun pendant les vacances ?',
                ["Volley-ball", "Cyclisme", "Natation", "Skateboard"],
                1),
            Question(
                'Quel loisir est typiquement pratiqué dans les villages lors des fêtes au Cameroun ?',
                [
                  "Chant traditionnel",
                  "Course de pirogues",
                  "Danse traditionnelle",
                  "Jeux de société"
                ],
                2)
          ],
        ),
      ],
    ),
    Category(
      name: 'Science Naturelle',
      icon: Icons
          .science, // Utilisez une icône pour Python (ajoutez une icône personnalisée si nécessaire)
      quizSets: [
        QuizSet(
          name: 'Quiz Set 1',
          questions: [
            Question('Quel est l\'animal terrestre le plus grand d\'Afrique ?',
                ["Éléphant d\'Afrique", "Girafe", "Rhinocéros", "Lion"], 1),
            Question(
                'Quel est le plus grand lac d\'Afrique ?',
                ["Lac Victoria", "Lac Tanganyika", "Lac Malawi", "Lac Tchad"],
                0),
            Question('Quel est le nom du désert le plus vaste d\'Afrique ?',
                ["Sahara", "Kalahari", "Namib", "Danakil"], 0),
            Question(
                'Quel arbre emblématique d\'Afrique est connu pour stocker de grandes quantités d\'eau dans son tronc ?',
                ["Baobab", "Acacia", "Moringa", "Eucalyptus"],
                0),
            Question('Quel animal est souvent appelé "le roi de la savane" ?',
                ["Lion", "Guépard", "Éléphant", "Hippopotame"], 0),
            Question('Quel fleuve africain est le plus long ?',
                ["Nil", "Congo", "Zambèze", "Niger"], 0),
            Question(
                'Quelle forêt est la plus grande d\'Afrique ?',
                [
                  "Forêt du Congo",
                  "Forêt d\'Ituri",
                  "Forêt de la Ruwenzori",
                  "Forêt d\'Ébène"
                ],
                0),
            Question('Quel animal africain est le plus rapide sur terre ?',
                ["Guépard", "Lion", "Antilope", "Autruche"], 0),
            Question(
                'Quelle montagne est le plus haut sommet d\'Afrique ?',
                [
                  "Mont Kilimandjaro",
                  "Mont Kenya",
                  "Mont Elgon",
                  "Mont Rwenzori"
                ],
                0),
            Question(
                'Quel est le nom de la région africaine connue pour ses vastes plaines et ses migrations de gnous ?',
                ["Serengeti", "Sahara", "Kalahari", "Delta de l\'Okavango"],
                0)
          ],
        ),
        QuizSet(
          name: 'Quiz Set 2',
          questions: [
            Question(
                'Quel est le plus haut sommet du Cameroun ?',
                [
                  "Mont Cameroun",
                  "Mont Manengouba",
                  "Mont Oku",
                  "Mont Bamboutos"
                ],
                0),
            Question(
                'Quel est le nom du parc national le plus ancien du Cameroun ?',
                [
                  "Parc National de Waza",
                  "Parc National de Korup",
                  "Parc National de Lobéké",
                  "Parc National de Bouba Ndjida"
                ],
                0),
            Question(
                'Quel grand mammifère peut être trouvé dans le parc national de Waza ?',
                ["Éléphant", "Gorille", "Lion", "Hippopotame"],
                2),
            Question(
                'Quelle est la plus grande forêt du Cameroun ?',
                [
                  "Forêt de Korup",
                  "Forêt du Dja",
                  "Forêt de Campo Ma\'an",
                  "Forêt de Bénoué"
                ],
                1),
            Question('Quel est le principal fleuve qui traverse le Cameroun ?',
                ["Sanaga", "Logone", "Wouri", "Benue"], 0),
            Question(
                'Quel est le nom du lac volcanique qui a provoqué une catastrophe en 1986 au Cameroun ?',
                ["Lac Nyos", "Lac Tison", "Lac Oku", "Lac Barombi Mbo"],
                0),
            Question(
                'Quelle espèce d\'oiseaux rares peut être observée dans le parc national de Korup ?',
                [
                  "Perroquet jaco",
                  "Touraco violet",
                  "Aigle pêcheur",
                  "Martin-pêcheur pygmée"
                ],
                1),
            Question(
                'Quel type de forêt peut être trouvé dans la région du Sud-Ouest du Cameroun ?',
                ["Forêt tropicale", "Savane", "Mangrove", "Forêt de montagne"],
                0),
            Question(
                'Quel est le nom du plateau situé au nord-ouest du Cameroun connu pour sa biodiversité ?',
                [
                  "Plateau de Bamenda",
                  "Plateau de l\'Adamaoua",
                  "Plateau de Foumban",
                  "Plateau de Bafut"
                ],
                0),
            Question(
                'Quel grand animal est protégé dans le parc national de Bouba Ndjida ?',
                [
                  "Rhinocéros noir",
                  "Éléphant de forêt",
                  "Gorille des plaines",
                  "Buffle d\'Afrique"
                ],
                0)
          ],
        ),
      ],
    ),
    Category(
      name: 'Art et Musique',
      icon: Icons
          .music_note, // Utilisez une icône pour Python (ajoutez une icône personnalisée si nécessaire)
      quizSets: [
        QuizSet(
          name: 'Quiz Set 1',
          questions: [
            Question(
                'Quel instrument de musique est souvent utilisé dans la musique traditionnelle africaine ?',
                ["Djembé", "Guitare", "Flûte", "Piano"],
                0),
            Question(
                'Quel style de musique est originaire de l\'Afrique de l\'Ouest et est connu pour ses rythmes et ses chants envoûtants ?',
                ["Afrobeat", "Reggae", "Jazz", "Highlife"],
                3),
            Question(
                'Quel pays africain est célèbre pour le genre musical appelé "Kora" ?',
                ["Mali", "Nigeria", "Afrique du Sud", "Kenya"],
                0),
            Question(
                'Quel artiste africain est souvent appelé le "roi de l\'Afrobeat" ?',
                [
                  "Fela Kuti",
                  "Youssou N\'Dour",
                  "Ali Farka Touré",
                  "Miriam Makeba"
                ],
                0),
            Question(
                'Quelle est la danse traditionnelle populaire en Afrique du Sud ?',
                ["Gwara Gwara", "Makossa", "Ndombolo", "Azonto"],
                0),
            Question(
                'Quel artiste africain est connu pour la chanson "Pata Pata" ?',
                [
                  "Miriam Makeba",
                  "Angélique Kidjo",
                  "Salif Keita",
                  "Manu Dibango"
                ],
                0),
            Question(
                'Quel pays africain est célèbre pour son art de sculpture sur bois ?',
                ["Nigéria", "Éthiopie", "Kenya", "Ghana"],
                3),
            Question(
                'Quel genre musical est associé aux griots, les conteurs traditionnels d\'Afrique de l\'Ouest ?',
                ["Mbalax", "Blues", "Gospel", "Mande"],
                3),
            Question(
                'Quel festival en Afrique est célèbre pour ses spectacles d\'art et de musique ?',
                [
                  "FESPACO",
                  "Sauti za Busara",
                  "Festival Panafricain",
                  "Gnaoua Festival"
                ],
                2),
            Question(
                'Quel pays africain est connu pour le genre musical appelé "Makossa" ?',
                ["Cameroun", "Côte d\'Ivoire", "Gabon", "Congo"],
                0)
          ],
        ),
        QuizSet(
          name: 'Quiz Set 2',
          questions: [
            Question(
                'Quel genre musical est originaire du Cameroun et est très populaire ?',
                ["Makossa", "Highlife", "Kizomba", "Afrobeat"],
                0),
            Question(
                'Quel instrument de musique est traditionnellement utilisé dans la musique camerounaise ?',
                ["Balafon", "Kora", "Tambour", "Maracas"],
                0),
            Question(
                'Quel célèbre musicien camerounais est connu pour la chanson "Soul Makossa" ?',
                [
                  "Manu Dibango",
                  "Richard Bona",
                  "Sam Fan Thomas",
                  "Francis Bebey"
                ],
                0),
            Question(
                'Quelle danse est populaire dans la région de Douala au Cameroun ?',
                ["Assiko", "Bikutsi", "Ndombolo", "Azonto"],
                1),
            Question(
                'Quel artiste camerounais est reconnu pour sa musique jazz et ses performances à la basse ?',
                ["Richard Bona", "Manu Dibango", "Petit Pays", "Salif Keita"],
                0),
            Question(
                'Quel style de musique traditionnelle est originaire du peuple Bamiléké au Cameroun ?',
                ["Bend-skin", "Makossa", "Bikutsi", "Mangambeu"],
                3),
            Question(
                'Quel artiste camerounais est surnommé "Petit Pays" ?',
                [
                  "Adolphe Claude Moundi",
                  "Ben Decca",
                  "Wes Madiko",
                  "Francis Bebey"
                ],
                0),
            Question(
                'Quel festival célèbre la culture et la musique au Cameroun ?',
                ["FESTAC", "Ngondo", "FESPACO", "Sauti za Busara"],
                1),
            Question(
                'Quel genre musical, né au Cameroun, mélange la musique traditionnelle avec des influences modernes ?',
                ["Bikutsi", "Makossa", "Afropop", "Jazz Fusion"],
                1),
            Question(
                'Quel célèbre chanteur camerounais est connu pour son influence dans la musique Bikutsi ?',
                [
                  "Anne-Marie Nzié",
                  "Eboa Lotin",
                  "Sam Fan Thomas",
                  "Manu Dibango"
                ],
                0)
          ],
        ),
      ],
    ),
    // Ajoutez plus de catégories avec des sets de quiz et des questions
  ];
}
