import 'package:flutter/material.dart';

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Posting')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TextField(
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Tulis sesuatu...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                // Placeholder: in a real app you'd create the post and pop
                Navigator.pop(context);
              },
              child: const Text('Posting'),
            ),
          ],
        ),
      ),
    );
  }
}
