import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../provider/flashcard_provider.dart';
import '../widgets/flashcard_item.dart';
import 'add_edit_screen.dart';

class FlashcardListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final flashcards = Provider.of<FlashcardProvider>(context).flashcards;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.greenAccent, Colors.white70])),
               /// orr ///
      //   image: DecorationImage(
      //       image: AssetImage("assets/back image.png"),
      //       fit: BoxFit.cover
      //   ),
      // ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.blue,
          title: const Text('Flashcards'),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: [Colors.lightBlueAccent, Colors.purpleAccent]),
            ),
          ),
        ),
        body: flashcards.isEmpty
            ? const Center(child: Text('No flashcards yet. Add some!'))
            : ListView.builder(
          itemCount: flashcards.length,
          itemBuilder: (ctx, index) => FlashcardItem(
            flashcard: flashcards[index],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: "Add new \n Questions & Answers",
          child: const Icon(Icons.add),
          onPressed: () {
            Get.to(()=>AddEditFlashcardScreen());                                 /// state management use
                 /// orr ///
            // Navigator.of(context).push(
            //   MaterialPageRoute(builder: (_) => AddEditFlashcardScreen()),
           // );
          },
        ),
      ),
    );
  }
}


