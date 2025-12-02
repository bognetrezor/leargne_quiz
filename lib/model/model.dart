import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon; // Utilisez IconData au lieu de String pour l'image
  final List<QuizSet> quizSets;

  Category({required this.name, required this.icon, required this.quizSets});
}

class QuizSet {
  final String name;
  final List<Question> questions;

  QuizSet({required this.name, required this.questions});
}

class Question {
  String question;
  List<String> options;
  int selectedIndex;

  Question(this.question, this.options, this.selectedIndex);
}
