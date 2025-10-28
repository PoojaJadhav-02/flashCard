import 'package:flutter/material.dart';
import '../model/flashcard_model.dart';

class FlashcardProvider with ChangeNotifier {
  final List<Flashcard> _flashcards = [];

  List<Flashcard> get flashcards => [..._flashcards];

  void addFlashcard(String question, String answer) {
    _flashcards.add(Flashcard(
      id: DateTime.now().toString(),
      question: question,
      answer: answer,
    ));
    notifyListeners();
  }


  void updateFlashcard(String id, String question, String answer) {
    final index = _flashcards.indexWhere((card) => card.id == id);
    if (index >= 0) {
      _flashcards[index] = Flashcard(id: id, question: question, answer: answer);
      notifyListeners();
    }
  }

  void deleteFlashcard(String id) {
    _flashcards.removeWhere((card) => card.id == id);
    notifyListeners();
  }
}
