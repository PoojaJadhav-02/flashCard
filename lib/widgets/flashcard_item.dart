import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../model/flashcard_model.dart';
import '../provider/flashcard_provider.dart';
import '../screens/add_edit_screen.dart';

class FlashcardItem extends StatelessWidget {
  final Flashcard flashcard;

  FlashcardItem({super.key, required this.flashcard});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        title: Text(flashcard.question),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: "Edit",
              icon: const Icon(Icons.edit),
              onPressed: () {
                Get.to(()=>AddEditFlashcardScreen(flashcard: flashcard));                /// State management use
                         /// orr  ///
                // Navigator.of(context).push(
                //   MaterialPageRoute(
                //     builder: (_) => AddEditFlashcardScreen(flashcard: flashcard),
                //   ),
                // );
              },
            ),
            IconButton(
              tooltip: "Delete",
              icon: const Icon(Icons.delete),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Confirm Delete'),
                    content: const Text('Are you sure you want to delete this flashcard?'),
                    actions: [
                      TextButton(
                        child: const Text('Cancel'),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      TextButton(
                        child: const Text('Delete'),
                        onPressed: () {
                          Provider.of<FlashcardProvider>(context, listen: false)
                              .deleteFlashcard(flashcard.id);
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Answer'),
              content: Text(flashcard.answer),
              actions: [
                TextButton(
                  child: const Text('Close'),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


