import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/flashcard_model.dart';
import '../provider/flashcard_provider.dart';

class AddEditFlashcardScreen extends StatefulWidget {
  final Flashcard? flashcard;

  AddEditFlashcardScreen({this.flashcard});

  @override
  _AddEditFlashcardScreenState createState() => _AddEditFlashcardScreenState();
}

class _AddEditFlashcardScreenState extends State<AddEditFlashcardScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _question;
  late String _answer;

  @override
  void initState() {
    super.initState();
    _question = widget.flashcard?.question ?? '';
    _answer = widget.flashcard?.answer ?? '';
  }

  void _saveForm() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      final flashcardProvider = Provider.of<FlashcardProvider>(context, listen: false);

      if (widget.flashcard == null) {
        flashcardProvider.addFlashcard(_question, _answer);
      } else {
        flashcardProvider.updateFlashcard(widget.flashcard!.id, _question, _answer);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.tealAccent, Colors.tealAccent])),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.cyan,
          title: Text(widget.flashcard == null ? 'Add Flashcard' : 'Edit Flashcard'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  initialValue: _question,
                  decoration: InputDecoration(labelText: 'Question',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  ),
                  validator: (value) => value!.isEmpty ? 'Question cannot be empty' : null,
                  onSaved: (value) => _question = value!,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  initialValue: _answer,
                  decoration:  InputDecoration(labelText: 'Answer',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  ),
                  validator: (value) => value!.isEmpty ? 'Answer cannot be empty' : null,
                  onSaved: (value) => _answer = value!,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.black),
                  onPressed: _saveForm,
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




//commit
//commit
// commit
